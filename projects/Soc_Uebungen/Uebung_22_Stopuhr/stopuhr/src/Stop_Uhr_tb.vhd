library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Stop_Uhr_tb is
end Stop_Uhr_tb;

architecture Behavioral of Stop_Uhr_tb is

    -- Component Declaration
    component Stop_Uhr
        port (
            clk   : in  std_logic;
            Start : in  std_logic;
            Stop  : in  std_logic;
            LED1  : out std_logic_vector(6 downto 0);
            LED2  : out std_logic_vector(6 downto 0);
            LED3  : out std_logic_vector(6 downto 0);
            LED4  : out std_logic_vector(6 downto 0)
        );
    end component;

    -- Inputs
    signal clk   : std_logic := '0';
    signal Start : std_logic := '0';
    signal Stop  : std_logic := '0';

    -- Outputs
    signal LED1 : std_logic_vector(6 downto 0);
    signal LED2 : std_logic_vector(6 downto 0);
    signal LED3 : std_logic_vector(6 downto 0);
    signal LED4 : std_logic_vector(6 downto 0);

    -- Clock period definition
    constant clk_period : time := 125 ns;  -- 8 MHz = 125 ns period

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: Stop_Uhr
        port map (
            clk   => clk,
            Start => Start,
            Stop  => Stop,
            LED1  => LED1,
            LED2  => LED2,
            LED3  => LED3,
            LED4  => LED4
        );

    -- Clock process
    clk_process: process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- Initial state: stopped
        Start <= '0';
        Stop <= '0';
        wait for 100 ns;
        
        -- Start the stopwatch
        Start <= '1';
        wait for clk_period;
        Start <= '0';
        wait for 2 ms;  -- Let it run for 2 milliseconds
        
        -- Stop the stopwatch
        Stop <= '1';
        wait for clk_period;
        Stop <= '0';
        wait for 500 us;
        
        -- Start again
        Start <= '1';
        wait for clk_period;
        Start <= '0';
        wait for 5 ms;  -- Let it run longer
        
        -- Stop again
        Stop <= '1';
        wait for clk_period;
        Stop <= '0';
        wait;
    end process;

end Behavioral;
