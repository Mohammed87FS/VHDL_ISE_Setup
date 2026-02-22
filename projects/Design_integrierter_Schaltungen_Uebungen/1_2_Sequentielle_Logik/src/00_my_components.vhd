----------------------------------------------------------------------------------
-- Package: my_components
-- DiS 1 Übungen - 1.2 Sequentielle Logik - Alle Komponentendeklarationen
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package my_components is

    -- 1.2.1 Up Counter
    component up_counter
    port (
        clk : in  std_logic;
        res : in  std_logic;
        CE  : in  std_logic;
        Q   : out std_logic_vector(3 downto 0);
        TC  : out std_logic
    );
    end component;

    -- 1.2.2 Universal Counter
    component universal_counter
    port (
        clk     : in  std_logic;
        res     : in  std_logic;
        CE      : in  std_logic;
        load    : in  std_logic;
        up_down : in  std_logic;
        D       : in  std_logic_vector(3 downto 0);
        Q       : out std_logic_vector(3 downto 0);
        TC      : out std_logic
    );
    end component;

    -- 1.2.3 Ein-Phasen PWM
    component ein_phasen_pwm
    generic (N : integer := 8);
    port (
        clk        : in  std_logic;
        res        : in  std_logic;
        duty_cycle : in  std_logic_vector(7 downto 0);
        pwm_out    : out std_logic
    );
    end component;

    -- 1.2.4 Drei-Phasen PWM
    component drei_phasen_pwm
    generic (N : integer := 8);
    port (
        clk        : in  std_logic;
        res        : in  std_logic;
        duty_cycle : in  std_logic_vector(7 downto 0);
        pwm_a      : out std_logic;
        pwm_b      : out std_logic;
        pwm_c      : out std_logic
    );
    end component;

    -- 1.2.5 Load-able Shift Register
    component load_able_shiftregister
    generic (N : integer := 8);
    port (
        clk       : in  std_logic;
        res       : in  std_logic;
        load      : in  std_logic;
        shift     : in  std_logic;
        shift_in  : in  std_logic;
        load_data : in  std_logic_vector(7 downto 0);
        data_out  : out std_logic_vector(7 downto 0)
    );
    end component;

    -- 1.2.6 Serial-In Parallel-Out Register
    component serial_in_parallel_out_register
    generic (N : integer := 8);
    port (
        clk     : in  std_logic;
        res     : in  std_logic;
        CE      : in  std_logic;
        ser_in  : in  std_logic;
        par_out : out std_logic_vector(7 downto 0)
    );
    end component;

    -- 1.2.7 Pulsgenerator
    component pulsgenerator
    generic (N : integer := 8);
    port (
        clk         : in  std_logic;
        res         : in  std_logic;
        CE          : in  std_logic;
        pulse_width : in  std_logic_vector(7 downto 0);
        trigger     : in  std_logic;
        pulse_out   : out std_logic
    );
    end component;

end package my_components;
