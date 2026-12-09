library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity DE1_SoC_Basic_Nios2_SOC is
port (
    -- Inputs
    CLOCK_50 : in std_logic;
    KEY      : in std_logic_vector(3 downto 0);
    SW       : in std_logic_vector(9 downto 0);
	 
	 
	     -- Ultrasonic sensor HC-SR04
    echo     : in  std_logic;
    trig     : out std_logic;
	 
	 
	 servo    : out std_logic;

    -- ADC
    ADC_CONVST : out std_logic;
    ADC_DIN    : out std_logic;
    ADC_DOUT   : in  std_logic;
    ADC_SCLK   : out std_logic;

    -- LEDs
    LEDR : out std_logic_vector(9 downto 0);

    -- 7-segment displays
    HEX0 : out std_logic_vector(6 downto 0);
    HEX1 : out std_logic_vector(6 downto 0);
    HEX2 : out std_logic_vector(6 downto 0);
    HEX3 : out std_logic_vector(6 downto 0);
    HEX4 : out std_logic_vector(6 downto 0);
    HEX5 : out std_logic_vector(6 downto 0);
	 
	 VGA_CLK     : out std_logic;
	 VGA_HS      : out std_logic;
	 VGA_VS      : out std_logic;
	 VGA_BLANK_N : out std_logic;
	 VGA_SYNC_N  : out std_logic;
	 VGA_R       : out std_logic_vector(7 downto 0);
	 VGA_G       : out std_logic_vector(7 downto 0);
	 VGA_B       : out std_logic_vector(7 downto 0)
	 
);
end entity DE1_SoC_Basic_Nios2_SOC;


architecture struct of DE1_SoC_Basic_Nios2_SOC is

    component DE1_SoC_QSYS is
        port (
            adc_ltc2308_conduit_end_CONVST   : out std_logic;
            adc_ltc2308_conduit_end_SCK      : out std_logic;
            adc_ltc2308_conduit_end_SDI      : out std_logic;
				
				servo_external_export : out std_logic;
				
            adc_ltc2308_conduit_end_SDO      : in  std_logic := 'X';

            clk_clk                          : in  std_logic := 'X';

            key_external_connection_export   :
                in std_logic_vector(3 downto 0) := (others => 'X');

            pll_sys_locked_export            : out std_logic;
            pll_sys_outclk2_clk              : out std_logic;

            reset_reset_n                    : in std_logic := 'X';

            sw_external_connection_export    :
                in std_logic_vector(9 downto 0) := (others => 'X');

            avalon_pwm_inst_led_pwm_readdata :
                out std_logic_vector(9 downto 0);

            seven_seg_seven_seg_pwm_hex0     :
                out std_logic_vector(6 downto 0);

            seven_seg_seven_seg_pwm_hex1     :
                out std_logic_vector(6 downto 0);

            seven_seg_seven_seg_pwm_hex2     :
                out std_logic_vector(6 downto 0);

            seven_seg_seven_seg_pwm_hex3     :
                out std_logic_vector(6 downto 0);

            seven_seg_seven_seg_pwm_hex4     :
                out std_logic_vector(6 downto 0);

            seven_seg_seven_seg_pwm_hex5     :
                out std_logic_vector(6 downto 0);
				
				
				    -- Ultrasonic telemeter
					 
            telemetre_us_external_echo :
                in std_logic := 'X';

            telemetre_us_external_dist_cm :
                out std_logic_vector(9 downto 0);

            telemetre_us_external_trig :
                out std_logic;
					 
				vga_external_CLK   : out std_logic;
				vga_external_HS    : out std_logic;
				vga_external_VS    : out std_logic;
				vga_external_BLANK : out std_logic;
				vga_external_SYNC  : out std_logic;
				vga_external_R     : out std_logic_vector(7 downto 0);
				vga_external_G     : out std_logic_vector(7 downto 0);
				vga_external_B     : out std_logic_vector(7 downto 0)
				
				
        );
    end component DE1_SoC_QSYS;

begin

    u0 : component DE1_SoC_QSYS
        port map (
            -- ADC
            adc_ltc2308_conduit_end_CONVST   => ADC_CONVST,
            adc_ltc2308_conduit_end_SCK      => ADC_SCLK,
            adc_ltc2308_conduit_end_SDI      => ADC_DIN,
            adc_ltc2308_conduit_end_SDO      => ADC_DOUT,
			

            -- Clock
            clk_clk                          => CLOCK_50,

            -- Push buttons
            key_external_connection_export   => KEY,

            -- PLL outputs not used externally
            pll_sys_locked_export            => open,
            pll_sys_outclk2_clk              => open,

            -- Reset
            reset_reset_n                    => KEY(0),

            -- Switches
            sw_external_connection_export    => SW,

            -- Custom PWM peripheral
            avalon_pwm_inst_led_pwm_readdata => LEDR,

            -- Custom seven-segment peripheral
            seven_seg_seven_seg_pwm_hex0     => HEX0,
            seven_seg_seven_seg_pwm_hex1     => HEX1,
            seven_seg_seven_seg_pwm_hex2     => HEX2,
            seven_seg_seven_seg_pwm_hex3     => HEX3,
            seven_seg_seven_seg_pwm_hex4     => HEX4,
            seven_seg_seven_seg_pwm_hex5     => HEX5,
				
				            -- Ultrasonic telemeter
            telemetre_us_external_echo    => echo,
            telemetre_us_external_dist_cm => open,
            telemetre_us_external_trig    => trig,
				servo_external_export => servo,
				
				vga_external_CLK   => VGA_CLK,
				vga_external_HS    => VGA_HS,
				vga_external_VS    => VGA_VS,
				vga_external_BLANK => VGA_BLANK_N,
				vga_external_SYNC  => VGA_SYNC_N,
				vga_external_R     => VGA_R,
				vga_external_G     => VGA_G,
				vga_external_B     => VGA_B
				
        );

end architecture struct;