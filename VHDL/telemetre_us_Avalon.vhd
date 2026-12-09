library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity telemetre_us_Avalon is
    port (
        clk        : in  std_logic;
        rst_n      : in  std_logic;

        echo       : in  std_logic;
        trig       : out std_logic;

        chipselect : in  std_logic;
        read_n     : in  std_logic;

        dist_cm    : out std_logic_vector(9 downto 0);
        readdata   : out std_logic_vector(31 downto 0)
    );
end telemetre_us_Avalon;


architecture rtl of telemetre_us_Avalon is

    signal distance : std_logic_vector(9 downto 0);

begin

    
    -- Our already-tested HC-SR04 operational IP
    
    TELEMETRE : entity work.telemetre_us_HC_SR04
        port map (
            clk     => clk,
            rst_n   => rst_n,
            echo    => echo,
            trig    => trig,
            dist_cm => distance
        );


    
    -- Keep the distance available as an output
    
    dist_cm <= distance;


    
    -- Avalon read
    
    readdata <= (31 downto 10 => '0') & distance
                when chipselect = '1' and read_n = '0'
                else (others => '0');

end rtl;