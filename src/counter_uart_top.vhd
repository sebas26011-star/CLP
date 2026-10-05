library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_uart_top is
  generic (
    CLK_FREQ_HZ : positive := 125_000_000;
    BAUD_RATE   : positive := 9_600;
    COUNT_HZ    : positive := 1
  );
  port (
    clk : in  std_logic;
    rst : in  std_logic;
    rx  : in  std_logic;
    tx  : out std_logic;
    led : out std_logic_vector(3 downto 0);
    
    --desde el vio
    
    vio_run        : in  std_logic := '0';
    vio_ascending  : in  std_logic := '1';
    out_rx_data    : out std_logic_vector(7 downto 0);
    out_rx_valid   : out std_logic;
    out_tx_busy    : out std_logic;
    out_count      : out std_logic_vector(7 downto 0);
    out_count_ticks: out std_logic_vector(31 downto 0)
    
  );
end entity;

architecture counter_uart_top_arq of counter_uart_top is
  constant COUNT_PERIOD_TICKS : positive := CLK_FREQ_HZ / COUNT_HZ;
  signal rx_data       : std_logic_vector(7 downto 0);
  signal rx_valid      : std_logic;
  signal tx_start      : std_logic := '0';
  signal tx_busy       : std_logic;
  signal run           : std_logic := '0';
  signal ascending     : std_logic := '1';
  signal count         : unsigned(7 downto 0) := (others => '0');
  signal count_ticks   : natural range 0 to COUNT_PERIOD_TICKS - 1 := 0;
begin
  receiver : entity work.uart_rx
    generic map (CLK_FREQ_HZ => CLK_FREQ_HZ, BAUD_RATE => BAUD_RATE)
    port map (clk => clk, rst => rst, rx => rx, data => rx_data, data_valid => rx_valid);

  transmitter : entity work.uart_tx
    generic map (CLK_FREQ_HZ => CLK_FREQ_HZ, BAUD_RATE => BAUD_RATE)
    port map (clk => clk, rst => rst, start => tx_start, data => rx_data, tx => tx, busy => tx_busy);

  process (clk)
  begin
    if rising_edge(clk) then
      tx_start <= '0';
      if rst = '1' then
        run         <= '0';
        ascending   <= '1';
        count       <= (others => '0');
        count_ticks <= 0;
      else
        -- Comandos ASCII: U, D, S, P y R. Se hace eco de cada comando v??lido.
        if rx_valid = '1' then
          case rx_data is
            when x"55" => ascending <= '1'; -- U
            when x"44" => ascending <= '0'; -- D
            when x"53" => run       <= '1'; -- S
            when x"50" => run       <= '0'; -- P
            when x"52" =>             -- R
              count <= (others => '0');
              run   <= '0';
            when others => null;
          end case;
          if tx_busy = '0' then
            tx_start <= '1';
          end if;
        end if;

        -- El reinicio por UART tiene prioridad sobre un posible pulso de conteo.
        if (rx_valid = '1') and (rx_data = x"52") then
          count_ticks <= 0;
        elsif count_ticks = COUNT_PERIOD_TICKS - 1 then
          count_ticks <= 0;
			  if (run = '1' or vio_run = '1') then
				if (ascending = '1' and vio_ascending = '1') then
				  count <= count + 1;
				else
				  count <= count - 1;
				end if;
			  end if;
        else
          count_ticks <= count_ticks + 1;
        end if;
      end if;
    end if;
  end process;

  -- La Arty Z7-10 dispone de cuatro LED monocrom??ticos; se muestra el nibble bajo.
    out_rx_data     <= rx_data;
    out_rx_valid    <= rx_valid;
    out_tx_busy     <= tx_busy;
    out_count       <= std_logic_vector(count);
    out_count_ticks <= std_logic_vector(to_unsigned(count_ticks, 32));
  led <= std_logic_vector(count(3 downto 0));
  
end architecture;
