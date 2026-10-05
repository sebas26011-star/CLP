library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_uart_top_VIO is
		  generic (
					CLK_FREQ_HZ : positive := 125_000_000;
					BAUD_RATE     : positive := 9_600;
					COUNT_HZ       : positive := 1
		  );
		  port (
					clk : in  std_logic;
					rst : in  std_logic;
					rx  : in  std_logic;
					tx  : out std_logic;
					led : out std_logic_vector(3 downto 0)
		  );
end entity counter_uart_top_VIO;

--wrapper para uart_top + VIO

architecture counter_uart_top_VIO_arq of counter_uart_top_VIO is
    
	--vio UART declaracion 
	
	COMPONENT vio_tp_uart
		  PORT (
					clk : IN STD_LOGIC;
					probe_in0 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);  --rx_data
					probe_in1 : IN STD_LOGIC_VECTOR(0 DOWNTO 0); --rx_valid
					probe_in2 : IN STD_LOGIC_VECTOR(0 DOWNTO 0); --tx_busy
					probe_in3 : IN STD_LOGIC_VECTOR(7 DOWNTO 0); --count
					probe_in4 : IN STD_LOGIC_VECTOR(31 DOWNTO 0); --count_ticks
					probe_out0 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0); --tx_start
					probe_out1 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0); --run
					probe_out2 : OUT STD_LOGIC_VECTOR(0 DOWNTO 0) --ascending
		  );
	END COMPONENT;
	
	
  --sxs de interconexion fisica
  
				signal rx_data_s     : std_logic_vector(7 downto 0) := (others => '0');
				signal rx_valid_s     : std_logic := '0';
				signal tx_busy_s     : std_logic := '0';
				signal count_s        : std_logic_vector(7 downto 0) := (others => '0');
				signal count_ticks_s  : std_logic_vector(31 downto 0) := (others => '0');

				signal tx_start_vio  : std_logic_vector(0 downto 0);
				signal run_vio       : std_logic_vector(0 downto 0);
				signal ascending_vio : std_logic_vector(0 downto 0);
  
  
  
begin
		--instanciacion uart top
		uart_top_inst : entity work.counter_uart_top
		generic map(
					CLK_FREQ_HZ => CLK_FREQ_HZ,
					BAUD_RATE   => BAUD_RATE,
					COUNT_HZ    => COUNT_HZ
		)
		port map(
					clk => clk,
					rst => rst,
					rx  => rx,
					tx  => tx,
					led => led,
					
					vio_run         => run_vio(0),
                    vio_ascending   => ascending_vio(0),
                    out_rx_data     => rx_data_s,
                    out_rx_valid    => rx_valid_s,
                    out_tx_busy     => tx_busy_s,
                    out_count       => count_s,
                    out_count_ticks => count_ticks_s
		);


 --Instanciacion VIO UART
	 your_instance_name : vio_tp_uart
		   PORT MAP (
			 clk => clk,
			 
			 probe_in0 => rx_data_s,
			 probe_in1(0) => rx_valid_s,	
			 probe_in2(0) => tx_busy_s,
			 probe_in3 => count_s,
			 probe_in4 => count_ticks_s,
			 
			 probe_out0 => tx_start_vio,
			 probe_out1 => run_vio,
			 probe_out2 => ascending_vio
	   );
 

  
  
end architecture;
