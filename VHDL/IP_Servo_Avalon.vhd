library ieee;
use ieee.std_logic_1164.all;

entity IP_Servo_Avalon is
    port (
        clk        : in  std_logic;
        reset_n    : in  std_logic;
        chipselect : in  std_logic;
        write_n    : in  std_logic;
        writedata  : in  std_logic_vector(31 downto 0);
        commande   : out std_logic
    );
end IP_Servo_Avalon;


architecture rtl of IP_Servo_Avalon is

    signal position : std_logic_vector(7 downto 0) := (others => '0');

begin

    
    -- Avalon write
    
    process(clk, reset_n)
    begin

        if reset_n = '0' then

            position <= (others => '0');

        elsif rising_edge(clk) then

            -- Nios writes a new servo angle
            if chipselect = '1' and write_n = '0' then
                position <= writedata(7 downto 0);
            end if;

        end if;

    end process;


    
    -- Existing servo IP
    
    servo_inst : entity work.servomoteur
        port map (
            clk      => clk,
            reset_n  => reset_n,
            position => position,
            commande => commande
        );

end rtl;