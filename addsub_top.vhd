library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity addsub_top is
    Port ( SW   : in  STD_LOGIC_VECTOR (7 downto 0);
           BTNS : in  STD_LOGIC;
           LD   : out STD_LOGIC_VECTOR (4 downto 0);
           SEG  : out STD_LOGIC_VECTOR (6 downto 0);
           AN   : out STD_LOGIC_VECTOR (3 downto 0));
end addsub_top;

architecture Structural of addsub_top is

-- Component declaration for 4-bit adder/subtractor
    component addsub4 is
        Port ( A   : in  STD_LOGIC_VECTOR (3 downto 0);
               B   : in  STD_LOGIC_VECTOR (3 downto 0);
               S   : in  STD_LOGIC;
               Sum : out STD_LOGIC_VECTOR (3 downto 0);
               C4  : out STD_LOGIC);
    end component;
	 
	 -- Component declaration for 7-segment driver
    component seg7_driver is
        Port ( X   : in  STD_LOGIC_VECTOR (3 downto 0);
               SEG : out STD_LOGIC_VECTOR (6 downto 0));
    end component;

    signal result : STD_LOGIC_VECTOR (3 downto 0);
	 
	 
	 begin

    -- Instantiate 4-bit adder/subtractor unit
    U1: addsub4 port map (
        A   => SW(7 downto 4),
        B   => SW(3 downto 0),
        S   => BTNS,
        Sum => result,
        C4  => LD(4)
    );
	 
	 
	 -- Drive raw binary sum on LEDs LD3..LD0
    LD(3 downto 0) <= result;

    -- Instantiate 7-segment display driver
    U2: seg7_driver port map (
        X   => result,
        SEG => SEG
    );
	 
	 
	 -- Enable rightmost digit (AN0 active low)
    AN <= "1110";

end Structural;