----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     T_FF
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:     Toggle Flip-Flop with synchron Reset
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - T_FF tested
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.STD_LOGIC_ARITH.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.all;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity T_FF is
  port (
    clk   : in   std_logic;
    res   : in   std_logic;
    T     : in   std_logic;
    Q     : out  std_logic
  );
end T_FF;

architecture Behavioral of T_FF is
  signal Qi : std_logic;

begin

  Q <= Qi;

  -- T-FF with synchron Reset
  T_FF: process(clk)
  begin
    if rising_edge(clk) then
      if res='1' then
        Qi <= '0';
      elsif T='1' then
        Qi <= not Qi;
      end if;
    end if;
  end process;

end Behavioral;


