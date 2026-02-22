----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     counter_4bit
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - counter_4bit tested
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

entity counter_4bit is
  port (
    clk   : in  std_logic;
    res   : in  std_logic;
    CE    : in  std_logic;
    Q     : out std_logic_vector(3 downto 0); -- output of the counter, list of 4 bits. like [0,1,2,3]. downto is like a range 
    TC    : out std_logic -- terminal count signal. It is used to indicate that the counter has reached the maximum value.
  );
end counter_4bit;

architecture Behavioral of counter_4bit is
  signal cnt : std_logic_vector(3 downto 0) := "0000";

begin
  TC <= '1' when (cnt = "1111") and (CE = '1') else '0';
  Q  <= cnt;

-- 4bit up-counter with Count Enable
  Counter: process(clk)
  begin
    if rising_edge(clk) then
      if res = '1' then
        cnt <= "0000";
      elsif CE = '1' then
        cnt <= cnt + '1';
      end if;
    end if;
  end process;

end Behavioral;


