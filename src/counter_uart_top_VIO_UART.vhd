library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Integracion del contador con el IP VIO generado desde Vivado.
--
-- Para inyectar un comando:
--   1. Seleccionar vio_uart_select = '1'.
--   2. Colocar el codigo ASCII en vio_tx_data.
--   3. Aplicar un pulso bajo-alto-bajo en vio_tx_start.
-- El transmisor interno serializa el byte a 8N1 y lo conecta al RX del top.
entity counter_uart_top_VIO_UART is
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
    led : out std_logic_vector(3 downto 0)
  );
end entity counter_uart_top_VIO_UART;

architecture counter_uart_top_VIO_UART_arq of counter_uart_top_VIO_UART is
  component counter_uart_VIO
    port (
      clk        : in  std_logic;
      probe_in0  : in  std_logic_vector(0 downto 0);
      probe_in1  : in  std_logic_vector(7 downto 0);
      probe_in2  : in  std_logic_vector(0 downto 0);
      probe_in3  : in  std_logic_vector(0 downto 0);
      probe_in4  : in  std_logic_vector(7 downto 0);
      probe_in5  : in  std_logic_vector(31 downto 0);
      probe_out0 : out std_logic_vector(0 downto 0);
      probe_out1 : out std_logic_vector(0 downto 0);
      probe_out2 : out std_logic_vector(7 downto 0);
      probe_out3 : out std_logic_vector(0 downto 0);
      probe_out4 : out std_logic_vector(0 downto 0)
    );
  end component;

  constant BIT_TICKS : positive := CLK_FREQ_HZ / BAUD_RATE;

  type injector_state_t is (idle, send_start, send_data, send_stop);
  signal injector_state : injector_state_t := idle;
  signal injector_ticks : natural range 0 to BIT_TICKS - 1 := 0;
  signal injector_index : natural range 0 to 7 := 0;
  signal injector_shift : std_logic_vector(7 downto 0) := (others => '0');
  signal injector_serial : std_logic := '1';
  signal vio_tx_start_d : std_logic := '0';
  signal vio_uart_select : std_logic := '1';
  signal vio_tx_start : std_logic;
  signal vio_tx_data : std_logic_vector(7 downto 0);
  signal vio_run : std_logic;
  signal vio_ascending : std_logic;
  signal vio_uart_busy_s : std_logic;
  signal vio_rx_data_s : std_logic_vector(7 downto 0);
  signal vio_rx_valid_s : std_logic;
  signal vio_tx_busy_s : std_logic;
  signal vio_count_s : std_logic_vector(7 downto 0);
  signal vio_count_ticks_s : std_logic_vector(31 downto 0);
  signal probe_in0_s : std_logic_vector(0 downto 0);
  signal probe_in2_s : std_logic_vector(0 downto 0);
  signal probe_in3_s : std_logic_vector(0 downto 0);
  signal probe_out0_s : std_logic_vector(0 downto 0);
  signal probe_out1_s : std_logic_vector(0 downto 0);
  signal probe_out3_s : std_logic_vector(0 downto 0);
  signal probe_out4_s : std_logic_vector(0 downto 0);
  signal rx_to_core : std_logic;
begin
  -- VIO: probe_in observa señales internas; probe_out controla el inyector
  -- UART y los controles adicionales del contador.
  vio_uart_select <= probe_out0_s(0);
  vio_tx_start    <= probe_out1_s(0);
  vio_run         <= probe_out3_s(0);
  vio_ascending   <= probe_out4_s(0);

  probe_in0_s(0) <= vio_uart_busy_s;
  probe_in2_s(0) <= vio_rx_valid_s;
  probe_in3_s(0) <= vio_tx_busy_s;

  vio_instance : counter_uart_VIO
    port map (
      clk        => clk,
      probe_in0  => probe_in0_s,
      probe_in1  => vio_rx_data_s,
      probe_in2  => probe_in2_s,
      probe_in3  => probe_in3_s,
      probe_in4  => vio_count_s,
      probe_in5  => vio_count_ticks_s,
      probe_out0 => probe_out0_s,
      probe_out1 => probe_out1_s,
      probe_out2 => vio_tx_data,
      probe_out3 => probe_out3_s,
      probe_out4 => probe_out4_s
    );

  -- La seleccion permite conservar el adaptador UART externo o usar el
  -- generador interno disparado por VIO. En reposo UART transmite nivel alto.
  rx_to_core <= injector_serial when vio_uart_select = '1' else rx;
  vio_uart_busy_s <= '0' when injector_state = idle else '1';

  -- Transmisor UART de inyeccion: 8 bits, sin paridad, un bit de parada,
  -- LSB primero. Ignora nuevos pulsos mientras ya esta enviando un byte.
  process (clk)
  begin
    if rising_edge(clk) then
      vio_tx_start_d <= vio_tx_start;

      if rst = '1' then
        injector_state <= idle;
        injector_ticks <= 0;
        injector_index <= 0;
        injector_shift <= (others => '0');
        injector_serial <= '1';
        vio_tx_start_d <= '0';
      else
        case injector_state is
          when idle =>
            injector_ticks <= 0;
            injector_serial <= '1';
            if (vio_tx_start = '1') and (vio_tx_start_d = '0') then
              injector_shift <= vio_tx_data;
              injector_index <= 0;
              injector_serial <= '0';
              injector_state <= send_start;
            end if;

          when send_start =>
            if injector_ticks = BIT_TICKS - 1 then
              injector_ticks <= 0;
              injector_index <= 0;
              injector_serial <= injector_shift(0);
              injector_state <= send_data;
            else
              injector_ticks <= injector_ticks + 1;
            end if;

          when send_data =>
            if injector_ticks = BIT_TICKS - 1 then
              injector_ticks <= 0;
              if injector_index = 7 then
                injector_serial <= '1';
                injector_state <= send_stop;
              else
                injector_index <= injector_index + 1;
                injector_serial <= injector_shift(injector_index + 1);
              end if;
            else
              injector_ticks <= injector_ticks + 1;
            end if;

          when send_stop =>
            if injector_ticks = BIT_TICKS - 1 then
              injector_ticks <= 0;
              injector_serial <= '1';
              injector_state <= idle;
            else
              injector_ticks <= injector_ticks + 1;
            end if;
        end case;
      end if;
    end if;
  end process;

  counter : entity work.counter_uart_top
    generic map (
      CLK_FREQ_HZ => CLK_FREQ_HZ,
      BAUD_RATE   => BAUD_RATE,
      COUNT_HZ    => COUNT_HZ
    )
    port map (
      clk              => clk,
      rst              => rst,
      rx               => rx_to_core,
      tx               => tx,
      led              => led,
      vio_run          => vio_run,
      vio_ascending    => vio_ascending,
      out_rx_data      => vio_rx_data_s,
      out_rx_valid     => vio_rx_valid_s,
      out_tx_busy      => vio_tx_busy_s,
      out_count        => vio_count_s,
      out_count_ticks  => vio_count_ticks_s
    );
end architecture;
