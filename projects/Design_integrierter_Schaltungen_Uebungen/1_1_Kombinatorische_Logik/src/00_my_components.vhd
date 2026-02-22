----------------------------------------------------------------------------------
-- Package: my_components
-- DiS 1 Übungen - Alle Komponentendeklarationen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package my_components is

    -- 1.1.1 NAND-Gatter mit 3 Eingängen
    component nicht_und
    port (
        A : in  std_logic;
        B : in  std_logic;
        C : in  std_logic;
        Y : out std_logic
    );
    end component;

    -- 1.1.2 1-aus-4 Decoder
    component decoder_1_aus_4
    port (
        a : in  std_logic_vector(1 downto 0);
        y : out std_logic_vector(3 downto 0)
    );
    end component;

    -- 1.1.3 Dezimal zu binär Encoder
    component encoder_dezimal_zu_binaer
    port (
        d : in  std_logic_vector(9 downto 0);
        b : out std_logic_vector(3 downto 0)
    );
    end component;

    -- 1.1.4 Binär zu dezimal Encoder
    component encoder_binaer_zu_dezimal
    port (
        b : in  std_logic_vector(3 downto 0);
        d : out std_logic_vector(9 downto 0)
    );
    end component;

    -- 1.1.5 Gray Code zu binär Encoder
    component encoder_gray_to_binary
    port (
        g : in  std_logic_vector(3 downto 0);
        b : out std_logic_vector(3 downto 0)
    );
    end component;

    -- 1.1.6 Binär zu Gray Code Encoder
    component encoder_binary_to_gray
    port (
        b : in  std_logic_vector(3 downto 0);
        g : out std_logic_vector(3 downto 0)
    );
    end component;

    -- 1.1.7 8-Kanal Multiplexer
    component multiplexer_1_aus_8
    port (
        EN : in  std_logic;
        a  : in  std_logic_vector(2 downto 0);
        d  : in  std_logic_vector(7 downto 0);
        y  : out std_logic
    );
    end component;

    -- 1.1.8 4-Kanal Demultiplexer
    component demultiplexer_1_zu_4
    port (
        d  : in  std_logic;
        EN : in  std_logic;
        a  : in  std_logic_vector(1 downto 0);
        y  : out std_logic_vector(3 downto 0)
    );
    end component;

    -- 1.1.9 4-Bit Addierer
    component addierer
    port (
        A   : in  std_logic_vector(3 downto 0);
        B   : in  std_logic_vector(3 downto 0);
        Cin : in  std_logic;
        Y   : out std_logic_vector(3 downto 0);
        Cout: out std_logic
    );
    end component;

    -- 1.1.10 4-Bit ALU
    component ALU
    port (
        A   : in  std_logic_vector(3 downto 0);
        B   : in  std_logic_vector(3 downto 0);
        Cin : in  std_logic;
        S   : in  std_logic_vector(2 downto 0);
        Y   : out std_logic_vector(3 downto 0);
        Cout: out std_logic
    );
    end component;

end package my_components;
