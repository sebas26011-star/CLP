library ieee;
use ieee.std_logic_1164.all;

entity uart_tx is
  generic (
    CLK_FREQ_HZ : positive := 125_000_000;
    BAUD_RATE   : positive := 9_600
  );
  port (
    clk   : in  std_logic;
    rst   : in  std_logic;
    start : in  std_logic;
    data  : in  std_logic_vector(7 downto 0);
    tx    : out std_logic;
    busy  : out std_logic
  );
end entity;

architecture uart_tx_arq of uart_tx is
  constant BIT_TICKS : positive := CLK_FREQ_HZ / BAUD_RATE;
  type state_t is (idle, send_start, send_data, send_stop);
  signal state      : state_t := idle;
  signal tick_count : natural range 0 to BIT_TICKS - 1 := 0;
  signal bit_index  : natural range 0 to 7 := 0;
  signal shift_reg  : std_logic_vector(7 downto 0) := (others => '0');
begin
  process (clk)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        state      <= idle;
        tick_count <= 0;
        bit_index  <= 0;
        shift_reg  <= (others => '0');
      else
        case state is
          when idle =>
            tick_count <= 0;
            if start = '1' then
              shift_reg <= data;
              state     <= send_start;
            end if;

          when send_start =>
            if tick_count = BIT_TICKS - 1 then
              tick_count <= 0;
              bit_index  <= 0;
              state      <= send_data;
            else
              tick_count <= tick_count + 1;
            end if;

          when send_data =>
            if tick_count = BIT_TICKS - 1 then
              tick_count <= 0;
              if bit_index = 7 then
                state <= send_stop;
              else
                bit_index <= bit_index + 1;
              end if;
            else
              tick_count <= tick_count + 1;
            end if;

          when send_stop =>
            if tick_count = BIT_TICKS - 1 then
              tick_count <= 0;
              state      <= idle;
            else
              tick_count <= tick_count + 1;
            end if;
        end case;
      end if;
    end if;
  end process;

  tx   <= '0' when state = send_start else
          shift_reg(bit_index) when state = send_data else '1';
  busy <= '0' when state = idle else '1';
end architecture;
