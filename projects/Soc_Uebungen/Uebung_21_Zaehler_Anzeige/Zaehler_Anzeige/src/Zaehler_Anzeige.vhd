library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.FHWN_package.ALL;

entity Zaehler_Anzeige is
    port (
        clk : in  std_logic;
        CE  : in  std_logic;
        LED : out std_logic_vector(6 downto 0)
    );
end Zaehler_Anzeige;

architecture Structure of Zaehler_Anzeige is
    -- Interne Signale
    signal TC_prescaler : std_logic;
    signal counter_value : std_logic_vector(3 downto 0);
    
begin

    -- IC1: Prescaler (teilt Clock-Frequenz)
    IC1 : pre_scaler
        generic map (divider => 1000000)  -- Anpassen je nach gewünschter Geschwindigkeit
        port map (
            clk => clk,
            res => '0',
            CE  => CE,
            TC  => TC_prescaler
        );
    
    -- IC2: 4-Bit Counter
    IC2 : counter_4bit
        port map (
            clk => clk,
            res => '0',
            CE  => TC_prescaler,
            Q   => counter_value,
            TC  => open
        );
    
    -- IC3: 7-Segment Decoder
    IC3 : decoder_7_segment
        port map (
            EN => '1',
            d  => counter_value,
            y  => LED
        );

end Structure;