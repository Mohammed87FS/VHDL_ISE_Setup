----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     counter_modulo_N
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - counter_modulo_N tested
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

entity counter_modulo_N is
  port (
    clk     : in  std_logic;
    res     : in  std_logic;
    CE      : in  std_logic;
    CNTmax  : in  std_logic_vector(3 downto 0);
    Q       : out std_logic_vector(3 downto 0);
    TC      : out std_logic
  );
end counter_modulo_N;

architecture Behavioral of counter_modulo_N is
  signal cnt : std_logic_vector(3 downto 0) := (others => '0');  --Signal mit default Wert für Simulation

begin

  Q  <= cnt;
  TC <= '1' when (cnt = CNTmax and CE = '1') else '0';

-- 4bit up-counter with maximal Count Value and Count Enable
  counter: process(clk)
  begin
    if rising_edge(clk) then
      if res = '1' then
        cnt <= (others => '0');
      elsif CE = '1' then
        if cnt = CNTmax then
          cnt <= (others=>'0');
        else
          cnt <= cnt + 1;
        end if;
      end if;
    end if;
  end process;

end Behavioral;


