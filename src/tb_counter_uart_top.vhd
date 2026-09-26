library ieee;
use ieee.std_logic_1164.all;

-- Banco de pruebas funcional para counter_uart_top.
--
-- La simulacion dura 30 s. Se reducen las frecuencias mediante genericos para
-- que Vivado pueda ejecutarla rapidamente: 1 kHz de reloj y 100 baudios. La
-- receptor y transmisor conservan una temporizacion UART con un numero entero
-- de ciclos por bit; solo se reduce la escala temporal para la simulacion.
entity tb_counter_uart_top is
end entity;

architecture sim of tb_counter_uart_top is
  constant SIM_CLK_FREQ_HZ_tb : positive := 96000;
  constant SIM_BAUD_RATE_tb   : positive := 9600;
  constant CLK_PERIOD_tb      : time     := 1 sec / SIM_CLK_FREQ_HZ_tb;
  constant BIT_PERIOD_tb      : time     := 1 sec / SIM_BAUD_RATE_tb;

  signal clk_tb : std_logic := '0';
  signal rst_tb : std_logic := '1';
  signal rx_tb  : std_logic := '1';
  signal tx_tb  : std_logic;
  signal led_tb : std_logic_vector(3 downto 0);
begin
  dut : entity work.counter_uart_top
    generic map (
      CLK_FREQ_HZ => SIM_CLK_FREQ_HZ_tb,
      BAUD_RATE   => SIM_BAUD_RATE_tb ,
      COUNT_HZ    => 1
    )
    port map (
      clk => clk_tb,
      rst => rst_tb,
      rx  => rx_tb,l coman
      tx  => tx_tb,
      led => led_tb
    );

  clk_tb <= not clk_tb after CLK_PERIOD_tb / 2;

  stimulus : process
    -- Envia un caracter UART 8N1, LSB primero.
    procedure uart_send(constant byte : std_logic_vector(7 downto 0)) is
    begin
      rx_tb <= '0';                       -- bit de inicio
      wait for BIT_PERIOD_tb;
      for bit_number in 0 to 7 loop
        rx_tb <= byte(bit_number);
        wait for BIT_PERIOD_tb;
      end loop;
      rx_tb <= '1';                       -- bit de parada
      wait for BIT_PERIOD_tb;
    end procedure;
  begin
    -- Reinicio por boton.
    rst_tb <= '1';
    wait for 20 ms;
    rst_tb <= '0';
    wait for 20 ms;
    assert led_tb = "0000"
      report "El contador no inicia en cero" severity error;

    -- U y S: debe contar ascendentemente hasta 3.
    uart_send(x"55");                 -- U
    uart_send(x"53");                 -- S
    wait for 3 sec;
    assert led_tb = "0011"
      report "El comando U/S no produjo tres incrementos" severity error;

    -- P: el valor debe mantenerse aunque transcurra mas de un periodo.
    uart_send(x"50");                 -- P
    wait for 1200 ms;
    assert led_tb = "0011"
      report "El comando P no detuvo el contador" severity error;

    -- D y S: dos pulsos descendentes llevan 3 a 1.
    uart_send(x"44");                 -- D
    uart_send(x"53");                 -- S
    wait for 2 sec;
    assert led_tb = "0001"
      report "El comando D/S no produjo dos decrementos" severity error;

    -- R: borra y deja el contador pausado.
    uart_send(x"52");                 -- R
    wait for 1200 ms;
    assert led_tb = "0000"
      report "El comando R no reinicio o no pauso el contador" severity error;

    -- Se verifica de nuevo U, S y P despues del reinicio.
    uart_send(x"55");                 -- U
    uart_send(x"53");                 -- S
    wait for 5100 ms;
    uart_send(x"50");                 -- P
    wait for 1200 ms;
    assert led_tb = "0101"
      report "El contador no llego a cinco despues de R, U y S" severity error;

    -- Mantiene la simulacion activa hasta completar exactamente 30 s.
    wait for 14660 ms;
    assert led_tb = "0101"
      report "El contador cambio despues de la pausa final" severity error;

    report "TB finalizado correctamente: U, D, S, P y R verificados en 30 s"
      severity note;
    -- Compatible con VHDL-2002/ModelSim. Ejecute "run 30 sec"; el proceso
    -- queda detenido despues de emitir el reporte final.
    wait;
  end process;
end architecture;
