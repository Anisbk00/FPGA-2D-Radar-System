library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity telemetre_us_HC_SR04 is
    port (
        clk     : in  std_logic;
        rst_n   : in  std_logic;
        echo    : in  std_logic;
        trig    : out std_logic;
        dist_cm : out std_logic_vector(9 downto 0)
    );
end telemetre_us_HC_SR04;


architecture rtl of telemetre_us_HC_SR04 is

    -- 50 MHz => 1 clock = 20 ns
    -- 10 us => 500 clock cycles
    constant TRIG_TIME : integer := 500;

    -- New measurement every 60 ms
    constant PERIOD_TIME : integer := 3_000_000;

    -- HC-SR04: about 58 us per cm
    -- 58 us x 50 clocks/us = 2900 clocks/cm
    constant CLOCKS_PER_CM : integer := 2900;

    signal trig_counter : integer range 0 to PERIOD_TIME := 0;

    signal echo_counter : integer range 0 to 2_500_000 := 0;
    signal echo_old     : std_logic := '0';

    signal distance : integer range 0 to 1023 := 0;

begin

    
    -- Convert the integer distance to a 10-bit output
    
    dist_cm <= std_logic_vector(to_unsigned(distance, 10));


    
    -- Generate the TRIG signal
    
    process(clk, rst_n)
    begin

        if rst_n = '0' then

            trig_counter <= 0;
            trig <= '0';

        elsif rising_edge(clk) then

            -- First 500 clocks = 10 us
            if trig_counter < TRIG_TIME then
                trig <= '1';
            else
                trig <= '0';
            end if;

            -- Restart every 60 ms
            if trig_counter = PERIOD_TIME - 1 then
                trig_counter <= 0;
            else
                trig_counter <= trig_counter + 1;
            end if;

        end if;

    end process;


    
    -- Measure the duration of ECHO
    
    process(clk, rst_n)
    begin

        if rst_n = '0' then

            echo_counter <= 0;
            echo_old <= '0';
            distance <= 0;

        elsif rising_edge(clk) then

            -- Remember previous ECHO value
            echo_old <= echo;


            -- While ECHO = 1, count clock cycles
            if echo = '1' then

                echo_counter <= echo_counter + 1;


            -- ECHO changed from 1 to 0:
            -- measurement is finished
            elsif echo_old = '1' and echo = '0' then

                distance <= echo_counter / CLOCKS_PER_CM;

                echo_counter <= 0;

            end if;

        end if;

    end process;

end rtl;