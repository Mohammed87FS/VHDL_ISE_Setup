----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2020
-- Design Name:
-- Module Name:     decoder_7_segment
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - decoder_7_segment tested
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

entity decoder_7_segment is
  port (
    EN    : in  std_logic;
    d     : in  std_logic_vector(3 downto 0);
    y     : out std_logic_vector(6 downto 0)
  );
end decoder_7_segment;

architecture behavior of decoder_7_segment is
  signal dec : std_logic_vector(6 downto 0);    -- Decoder Ausgang

begin

  y <= dec when EN='1' else "0000000";

--      a
--     ---
--  f |   | b
--     ---   <- g
--  e |   | c
--     ---
--      d

  with d select
    --       gfedcba        8421
    dec <=  "0000110" when "0001",   --1
            "1011011" when "0010",   --2
            "1001111" when "0011",   --3
            "1100110" when "0100",   --4
            "1101101" when "0101",   --5
            "1111101" when "0110",   --6
            "0000111" when "0111",   --7
            "1111111" when "1000",   --8
            "1101111" when "1001",   --9
            "1110111" when "1010",   --A
            "1111100" when "1011",   --b
            "0111001" when "1100",   --C
            "1011110" when "1101",   --d
            "1111001" when "1110",   --E
            "1110001" when "1111",   --F
            "0111111" when others;   --0

end behavior;


