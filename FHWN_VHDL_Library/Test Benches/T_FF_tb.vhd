----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     T_FF_tb
-- Project Name:
-- Target Device:
-- Tool versions:
-- Description:
--
-- VHDL Test Bench Created by ISE for module: T_FF
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - T_FF tested
-- Additional Comments:
--
-- Notes:
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation
-- simulation model.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;

entity T_FF_tb is
end    T_FF_tb;

architecture behavior of T_FF_tb is

  -- Component Declaration for the Unit Under Test (UUT)

  component T_FF
    port (
      clk : in  std_logic;
      res : in  std_logic;
      T   : in  std_logic;
      Q   : out std_logic
    );
  end component;


  --Inputs
  signal clk : std_logic := '0';
  signal res : std_logic := '0';
  signal T : std_logic := '0';

  --Outputs
  signal Q : std_logic;

  -- Clock period definitions
  constant clk_period : time := 10 ns;

begin

  -- Instantiate the Unit Under Test (UUT)
  uut: T_FF port map (
    clk => clk,
    res => res,
    T => T,
    Q => Q
  );

  -- Clock process definitions
  clk_process :process
  begin
    clk <= '0';
    wait for clk_period/2;
    clk <= '1';
    wait for clk_period/2;
  end process;


  -- Stimulus process
  stim_proc: process
  begin
    -- hold reset state for 100 ns.
    wait for 100 ns;
  
    res <= '1';
    wait for clk_period*10;
  
    -- insert stimulus here
    res <= '0';
    wait for clk_period*10;
  
    T <= '1';
    wait for clk_period*10;
  
    res <= '1';
    wait for clk_period*5;
    res <= '0';
    wait for clk_period*10;
  
    T <= '0';
    wait for clk_period*10;
  
  
    wait;
  end process;

end;


