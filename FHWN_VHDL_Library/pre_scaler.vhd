----------------------------------------------------------------------------------
-- Company:         FH Wiener Neustadt
-- Engineer:        HFK
--
-- Create Date:     2025
-- Design Name:
-- Module Name:     pre_scaler
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:    none
--
-- Revision:
-- Revision 0.01 - File Created
-- Revision 1.00 - pre_scaler tested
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

-- entity is like a class in C++, it is used to define the module.
entity pre_scaler is -- like a loop, this is the prescaler module. It is used to divide the clock frequency by a factor.
  generic (Divider: integer := 5); -- generic is like consturctor in C++, it is used to set the default value of the divider.
  port ( -- is like Function Parameters/Return Values
    clk   : in  std_logic; -- clock, this is the input clock. It is useful for the prescaler to count the clock cycles.
    res   : in  std_logic; -- reset, this is the reset signal. It is used to reset the counter to 0.
    CE    : in  std_logic; -- count enable, this is the count enable signal. It is used to enable the counter (meaning that the counter will count the clock cycles).
    TC    : out std_logic -- terminal count signal. It is used to indicate that the counter has reached the maximum value 
  );
end pre_scaler;

architecture Behavioral of pre_scaler is
  signal cnt: integer range 0 to (Divider-1) := 0; -- := is like a default value in C++.
  signal TC_latch: std_logic; -- latch means that the signal is stored and can be used later.
                              -- std_logic is like a boolean in C++.

begin

  TC <= TC_latch and CE;     -- <= is like an assignment in C++. and is like a logical AND in C++.

  Prescaler: process(clk)    --  in python, this is like a function call, prescaler(clk)
  begin
    if rising_edge(clk) then -- rising_edge is an event in VHDL. It is used to check if the clock is rising.
      if res = '1' then -- the difference between <= and = is that <= is  assignment and = is comparison in C++.
        cnt <= 0;
        TC_latch <= '0';
      elsif CE = '1' then -- CE is like a condition in C++. It is used to check if the count enable signal is high.
        if cnt = (Divider-1) then 
          cnt <= 0;
          TC_latch <= '1';
        else
          cnt <= cnt+1;
          TC_latch <= '0';
        end if; -- cnt
      end if; -- res
    end if; -- rising_edge
  end process;

end Behavioral;


-- in short, the behavior of the prescaler is as follows:
-- 1. if the reset signal is high (1), the counter is reset to 0 
----- and the terminal count signal (which is the output of the prescaler) is set to 0.
-- 2. if the count enable signal is high (1), the counter is incremented by 1.
-- 3. if the counter reaches the maximum value, the terminal count signal is set to 1 and the counter is reset to 0.
-- 4. if the count enable signal is low (0), the terminal count signal is set to 0.


-- The problem: different speeds---

-- Your clock: 8,000,000 ticks per second (too fast)
-- You need: 100,000 updates per second (slower)
-- The Solution:
-- Prescaler counts 80 clock ticks, then pulses once
-- Result: 8,000,000 ÷ 80 = 100,000 pulses per second