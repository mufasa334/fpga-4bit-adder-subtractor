library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity addsub4 is
    Port ( A   : in  STD_LOGIC_VECTOR (3 downto 0);
           B   : in  STD_LOGIC_VECTOR (3 downto 0);
           S   : in  STD_LOGIC;
           Sum : out STD_LOGIC_VECTOR (3 downto 0);
           C4  : out STD_LOGIC);
end addsub4;

architecture Structural of addsub4 is
-- Component declaration matching your exact FullAdder_G20 entity
    component FullAdder_G20 is
        Port ( A    : in  STD_LOGIC;
               B    : in  STD_LOGIC;
               Cin  : in  STD_LOGIC;
               S    : out STD_LOGIC;
               Cout : out STD_LOGIC);
    end component;

    -- Internal signals for conditional inversion and carry chain
    signal B_xor : STD_LOGIC_VECTOR (3 downto 0);
    signal C     : STD_LOGIC_VECTOR (4 downto 0);

begin

-- Mode S drives initial carry-in C0 (0 for addition, 1 for subtraction)
    C(0) <= S;

    -- Conditional inversion of B bits via XOR gates
    B_xor(0) <= B(0) xor S;
    B_xor(1) <= B(1) xor S;
    B_xor(2) <= B(2) xor S;
    B_xor(3) <= B(3) xor S;

    -- Instantiate 4 copies of your FullAdder_G20
    FA0: FullAdder_G20 port map (
        A    => A(0),
        B    => B_xor(0),
        Cin  => C(0),
        S    => Sum(0),
        Cout => C(1)
    );
	 
	 FA1: FullAdder_G20 port map (
        A    => A(1),
        B    => B_xor(1),
        Cin  => C(1),
        S    => Sum(1),
        Cout => C(2)
    );

    FA2: FullAdder_G20 port map (
        A    => A(2),
        B    => B_xor(2),
        Cin  => C(2),
        S    => Sum(2),
        Cout => C(3)
    );
	 
	 FA3: FullAdder_G20 port map (
        A    => A(3),
        B    => B_xor(3),
        Cin  => C(3),
        S    => Sum(3),
        Cout => C(4)
    );

    -- Carry flag C4 is the final carry-out
    C4 <= C(4);

end Structural;