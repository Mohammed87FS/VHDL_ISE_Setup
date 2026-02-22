----------------------------------------------------------------------------------
-- 1.1.3 Dezimal zu binär Encoder
-- DiS 1 Übungen - höchste aktive d-Eingabe bestimmt Ausgabe
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity encoder_dezimal_zu_binaer is
port (
    d : in  std_logic_vector(9 downto 0);
    b : out std_logic_vector(3 downto 0)
);
end encoder_dezimal_zu_binaer;

architecture Behavioral of encoder_dezimal_zu_binaer is
begin
    process(d)
    begin
        if    d(9) = '1' then b <= "1001";
        elsif d(8) = '1' then b <= "1000";
        elsif d(7) = '1' then b <= "0111";
        elsif d(6) = '1' then b <= "0110";
        elsif d(5) = '1' then b <= "0101";
        elsif d(4) = '1' then b <= "0100";
        elsif d(3) = '1' then b <= "0011";
        elsif d(2) = '1' then b <= "0010";
        elsif d(1) = '1' then b <= "0001";
        elsif d(0) = '1' then b <= "0000";
        else                  b <= "0000";
        end if;
    end process;
end Behavioral;
