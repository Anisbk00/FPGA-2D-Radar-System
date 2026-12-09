library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity servomoteur is
    port (
        clk      : in  std_logic;
        reset_n  : in  std_logic;
        position : in  std_logic_vector(7 downto 0);
        commande : out std_logic
    );
end servomoteur;


architecture rtl of servomoteur is

    -- 50 MHz clock
    -- 20 ms = 1 000 000 clock cycles
    constant PERIOD_CYCLES : integer := 1_000_000;

    signal counter : integer range 0 to PERIOD_CYCLES - 1 := 0;

begin

    process(clk, reset_n)

        variable angle       : integer;
        variable pulse_width : integer;

    begin

        if reset_n = '0' then

            counter  <= 0;
            commande <= '0';

        elsif rising_edge(clk) then

            
            -- Read desired angle
            
            angle := to_integer(unsigned(position));

            -- Limit the maximum value to 180 degrees
            if angle > 180 then
                angle := 180;
            end if;


            
            -- Convert angle to pulse width
            --
            -- 0°   -> 50 000 clocks  = 1 ms
            -- 90°  -> 75 000 clocks  = 1.5 ms
            -- 180° -> 100 000 clocks = 2 ms
            
            pulse_width := 50000 + (angle * 50000) / 180;


            
            -- Generate servo signal
            
            if counter < pulse_width then
                commande <= '1';
            else
                commande <= '0';
            end if;


            
            -- 20 ms period
            
            if counter = PERIOD_CYCLES - 1 then
                counter <= 0;
            else
                counter <= counter + 1;
            end if;

        end if;

    end process;

end rtl;