library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- AXI4-Lite counter peripheral. All addresses are byte offsets.
entity counter_axi_lite is
  generic (
    C_S_AXI_ADDR_WIDTH : positive := 6;
    C_S_AXI_DATA_WIDTH : positive := 32;
    C_DEFAULT_PERIOD   : positive := 125_000_000
  );
  port (
    s_axi_aclk    : in  std_logic;
    s_axi_aresetn : in  std_logic;
    s_axi_awaddr  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    s_axi_awvalid : in  std_logic;
    s_axi_awready : out std_logic;
    s_axi_wdata   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    s_axi_wstrb   : in  std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
    s_axi_wvalid  : in  std_logic;
    s_axi_wready  : out std_logic;
    s_axi_bresp   : out std_logic_vector(1 downto 0);
    s_axi_bvalid  : out std_logic;
    s_axi_bready  : in  std_logic;
    s_axi_araddr  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    s_axi_arvalid : in  std_logic;
    s_axi_arready : out std_logic;
    s_axi_rdata   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    s_axi_rresp   : out std_logic_vector(1 downto 0);
    s_axi_rvalid  : out std_logic;
    s_axi_rready  : in  std_logic;
    debug_count   : out std_logic_vector(7 downto 0);
    debug_enable  : out std_logic;
    debug_up      : out std_logic;
    debug_tick    : out std_logic
  );
end entity;

architecture rtl of counter_axi_lite is
  constant C_OKAY : std_logic_vector(1 downto 0) := "00";
  constant C_RESET_PERIOD : unsigned(31 downto 0) := to_unsigned(C_DEFAULT_PERIOD, 32);
  signal aw_pending : std_logic := '0';
  signal awaddr_hold : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
  signal w_pending : std_logic := '0';
  signal wdata_hold : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
  signal wstrb_hold : std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0) := (others => '0');
  signal bvalid_i : std_logic := '0';
  signal rvalid_i : std_logic := '0';
  signal rdata_i : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
  signal awready_i : std_logic;
  signal wready_i : std_logic;
  signal arready_i : std_logic;
  signal control_reg : std_logic_vector(1 downto 0) := "00"; -- enable, direction
  signal count_reg : unsigned(7 downto 0) := (others => '0');
  signal period_reg : unsigned(31 downto 0) := C_RESET_PERIOD;
  signal tick_count : unsigned(31 downto 0) := (others => '0');
  signal tick_pulse : std_logic := '0';

  function merge_bytes(old_value, new_value : std_logic_vector;
                       strobes : std_logic_vector) return std_logic_vector is
    variable result_value : std_logic_vector(old_value'range) := old_value;
  begin
    for lane in strobes'range loop
      if strobes(lane) = '1' then
        result_value(lane*8+7 downto lane*8) := new_value(lane*8+7 downto lane*8);
      end if;
    end loop;
    return result_value;
  end function;

  function read_register(addr : std_logic_vector; control : std_logic_vector;
                         count_value : unsigned; period_value : unsigned;
                         tick : std_logic) return std_logic_vector is
    variable result_value : std_logic_vector(31 downto 0) := (others => '0');
  begin
    case addr(5 downto 2) is
      when "0000" => result_value(1 downto 0) := control;
      when "0001" => result_value(7 downto 0) := std_logic_vector(count_value);
      when "0010" => result_value := std_logic_vector(period_value);
      when "0011" =>
        result_value(0) := control(0);
        result_value(1) := control(1);
        result_value(2) := tick;
      when "0100" => result_value := x"434E5401"; -- "CNT", version 1
      when others => null;
    end case;
    return result_value;
  end function;
begin
  assert C_S_AXI_DATA_WIDTH = 32
    report "counter_axi_lite supports a 32-bit AXI data bus" severity failure;
  assert C_S_AXI_ADDR_WIDTH >= 6
    report "counter_axi_lite requires at least 6 address bits" severity failure;

  awready_i <= not aw_pending and not bvalid_i;
  wready_i  <= not w_pending and not bvalid_i;
  arready_i <= not rvalid_i;
  s_axi_awready <= awready_i;
  s_axi_wready  <= wready_i;
  s_axi_bvalid  <= bvalid_i;
  s_axi_bresp   <= C_OKAY;
  s_axi_arready <= arready_i;
  s_axi_rvalid  <= rvalid_i;
  s_axi_rdata   <= rdata_i;
  s_axi_rresp   <= C_OKAY;
  debug_count   <= std_logic_vector(count_reg);
  debug_enable  <= control_reg(0);
  debug_up      <= control_reg(1);
  debug_tick    <= tick_pulse;

  process (s_axi_aclk)
    variable v_awaddr : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
    variable v_wdata : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    variable v_wstrb : std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
    variable v_aw_done, v_w_done : boolean;
    variable v_counter_override : boolean;
    variable merged : std_logic_vector(31 downto 0);
  begin
    if rising_edge(s_axi_aclk) then
      tick_pulse <= '0';
      if s_axi_aresetn = '0' then
        aw_pending <= '0';
        awaddr_hold <= (others => '0');
        w_pending <= '0';
        wdata_hold <= (others => '0');
        wstrb_hold <= (others => '0');
        bvalid_i <= '0';
        rvalid_i <= '0';
        rdata_i <= (others => '0');
        control_reg <= "00";
        count_reg <= (others => '0');
        period_reg <= C_RESET_PERIOD;
        tick_count <= (others => '0');
      else
        v_counter_override := false;
        if bvalid_i = '1' and s_axi_bready = '1' then
          bvalid_i <= '0';
        end if;

        v_awaddr := awaddr_hold;
        v_wdata := wdata_hold;
        v_wstrb := wstrb_hold;
        v_aw_done := aw_pending = '1';
        v_w_done := w_pending = '1';
        if s_axi_awvalid = '1' and awready_i = '1' then
          v_awaddr := s_axi_awaddr;
          v_aw_done := true;
          awaddr_hold <= s_axi_awaddr;
          aw_pending <= '1';
        end if;
        if s_axi_wvalid = '1' and wready_i = '1' then
          v_wdata := s_axi_wdata;
          v_wstrb := s_axi_wstrb;
          v_w_done := true;
          wdata_hold <= s_axi_wdata;
          wstrb_hold <= s_axi_wstrb;
          w_pending <= '1';
        end if;

        if v_aw_done and v_w_done and bvalid_i = '0' then
          aw_pending <= '0';
          w_pending <= '0';
          bvalid_i <= '1';
          case v_awaddr(5 downto 2) is
            when "0000" =>
              merged := (others => '0');
              merged(1 downto 0) := control_reg;
              merged := merge_bytes(merged, v_wdata, v_wstrb);
              control_reg <= merged(1 downto 0);
              if v_wstrb(0) = '1' then
                v_counter_override := true;
              end if;
              if v_wstrb(0) = '1' and v_wdata(2) = '1' then
                count_reg <= (others => '0');
                tick_count <= (others => '0');
              end if;
            when "0001" =>
              merged := (others => '0');
              merged(7 downto 0) := std_logic_vector(count_reg);
              merged := merge_bytes(merged, v_wdata, v_wstrb);
              count_reg <= unsigned(merged(7 downto 0));
              tick_count <= (others => '0');
              v_counter_override := true;
            when "0010" =>
              merged := std_logic_vector(period_reg);
              merged := merge_bytes(merged, v_wdata, v_wstrb);
              if unsigned(merged) /= 0 then
                period_reg <= unsigned(merged);
                tick_count <= (others => '0');
                v_counter_override := true;
              end if;
            when others => null;
          end case;
        end if;

        if rvalid_i = '1' and s_axi_rready = '1' then
          rvalid_i <= '0';
        end if;
        if s_axi_arvalid = '1' and arready_i = '1' then
          rdata_i <= read_register(s_axi_araddr, control_reg, count_reg, period_reg, tick_pulse);
          rvalid_i <= '1';
        end if;

        if v_counter_override then
          null;
        elsif control_reg(0) = '1' then
          if period_reg /= 0 and tick_count = period_reg - 1 then
            tick_count <= (others => '0');
            tick_pulse <= '1';
            if control_reg(1) = '1' then
              count_reg <= count_reg + 1;
            else
              count_reg <= count_reg - 1;
            end if;
          else
            tick_count <= tick_count + 1;
          end if;
        else
          tick_count <= (others => '0');
        end if;
      end if;
    end if;
  end process;
end architecture;
