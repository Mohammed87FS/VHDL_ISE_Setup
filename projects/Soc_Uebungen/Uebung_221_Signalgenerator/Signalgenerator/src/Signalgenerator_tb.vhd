library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Signalgenerator_tb is
end Signalgenerator_tb;

architecture Behavioral of Signalgenerator_tb is

    -- Component Declaration
    component Signalgenerator
        port ( 
            clk      : in  STD_LOGIC;
            res      : in  STD_LOGIC; 
            Data_out : out STD_LOGIC_vector(7 downto 0);
            DAC_CS   : out STD_LOGIC;
            DAC_CLK  : out STD_LOGIC;
            DAC_SDI  : out STD_LOGIC
        );
    end component;

    -- Inputs
    signal clk : std_logic := '0';
    signal res : std_logic := '0';

    -- Outputs
    signal Data_out : std_logic_vector(7 downto 0);
    signal DAC_CS   : std_logic;
    signal DAC_CLK  : std_logic;
    signal DAC_SDI  : std_logic;

    -- Clock period definition
    constant clk_period : time := 125 ns;  -- 8 MHz = 125 ns period

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: Signalgenerator
        port map (
            clk      => clk,
            res      => res,
            Data_out => Data_out,
            DAC_CS   => DAC_CS,
            DAC_CLK  => DAC_CLK,
            DAC_SDI  => DAC_SDI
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
        -- Reset
        res <= '1';
        wait for 100 ns;
        res <= '0';
        
        -- Let it run
        wait for 10 ms;  -- Observe several cycles
        
        wait;
    end process;

end Behavioral;
