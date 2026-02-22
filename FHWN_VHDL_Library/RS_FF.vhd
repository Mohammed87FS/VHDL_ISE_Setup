----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     RS_FF
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:     Set and Reset Flip-Flop with clock, Reset dominant
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - RS_FF tested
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

entity RS_FF is
  port (
    clk   : in  std_logic;
    R     : in  std_logic;
    S     : in  std_logic;
    Q     : out std_logic
  );
end RS_FF;

architecture Behavioral of RS_FF is
  signal cnt : std_logic_vector(3 downto 0) := "0000";

begin

-- RS-FF with clock
  RS: process(clk)
  begin
    if rising_edge(clk) then
      if R = '1' then
        Q <= '0';
      elsif S = '1' then
        Q <= '1';
      end if;
    end if;
  end process;

end Behavioral;


