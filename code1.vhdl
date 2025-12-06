library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity logic_expr is
    Port (
        b3 : in  STD_LOGIC;
        b2 : in  STD_LOGIC;
        b1 : in  STD_LOGIC;
        b0 : in  STD_LOGIC;
        F  : out STD_LOGIC
    );
end logic_expr;

architecture Behavioral of logic_expr is
begin

    F <= (not (b3 and b1)) or (b2 xor b0);
end Behavioral;