library ieee;
use ieee.std_logic_1164.all;

entity uart_rx is
  generic (
    CLK_FREQ_HZ : positive := 125_000_000;
    BAUD_RATE   : positive := 9_600
  );
  port (
    clk        : in  std_logic;
    rst        : in  std_logic;
    rx         : in  std_logic;
    data       : out std_logic_vector(7 downto 0);
    data_valid : out std_logic
  );
end entity;

architecture uart_rx_arq of uart_rx is
  constant BIT_TICKS      : positive := CLK_FREQ_HZ / BAUD_RATE;
  constant HALF_BIT_TICKS : positive := BIT_TICKS / 2;

  type state_t is (idle, start_check, receive_bits, stop_check);
  signal state       : state_t := idle;
  signal rx_meta     : std_logic := '1';
  signal rx_sync     : std_logic := '1';
  signal tick_count  : natural range 0 to BIT_TICKS - 1 := 0;
  signal bit_index   : natural range 0 to 7 := 0;
  signal shift_reg   : std_logic_vector(7 downto 0) := (others => '0');
begin
  -- Sincronizador de dos flip-flops para la entrada asíncrona.
  process (clk)
  begin
    if rising_edge(clk) then
      rx_meta <= rx;
      rx_sync <= rx_meta;
    end if;
  end process;

  process (clk)
  begin
    if rising_edge(clk) then
      data_valid <= '0';
      if rst = '1' then
        state      <= idle;
        tick_count <= 0;
        bit_index  <= 0;
        shift_reg  <= (others => '0');
        data       <= (others => '0');
      else
        case state is
          when idle =>
            tick_count <= 0;
            if rx_sync = '0' then
              state <= start_check;
            end if;

          when start_check =>
            if tick_count = HALF_BIT_TICKS - 1 then
              tick_count <= 0;
              if rx_sync = '0' then
                bit_index <= 0;
                state     <= receive_bits;
              else
                state <= idle;
              end if;
            else
              tick_count <= tick_count + 1;
            end if;

          when receive_bits =>
            if tick_count = BIT_TICKS - 1 then
              tick_count          <= 0;
              shift_reg(bit_index) <= rx_sync;
              if bit_index = 7 then
                state <= stop_check;
              else
                bit_index <= bit_index + 1;
              end if;
            else
              tick_count <= tick_count + 1;
            end if;

          when stop_check =>
            if tick_count = BIT_TICKS - 1 then
              tick_count <= 0;
              if rx_sync = '1' then
                data       <= shift_reg;
                data_valid <= '1';
              end if;
              state <= idle;
            else
              tick_count <= tick_count + 1;
            end if;
        end case;
      end if;
    end if;
  end process;
end architecture;
