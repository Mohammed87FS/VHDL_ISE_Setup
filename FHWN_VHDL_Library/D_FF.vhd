----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     D_FF
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:     Data Flip-Flop with synchron Reset
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - D_FF tested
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

entity D_FF is
  port (
    clk   : in  std_logic;
    res   : in  std_logic;
    D     : in  std_logic;
    Q     : out std_logic
  );
end D_FF;

architecture Behavioral of D_FF is

begin

  -- D-FF with synchron Reset
  FF: process(clk)
  begin
    if rising_edge(clk) then
      if res = '1' then
        Q <= '0';
      else
        Q <= D;
      end if;
    end if;
  end process;

end Behavioral;


