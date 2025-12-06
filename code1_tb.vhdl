library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_logic_expr is
end tb_logic_expr;

architecture test of tb_logic_expr is
    signal b3, b2, b1, b0 : STD_LOGIC := '0';
    signal F              : STD_LOGIC;

begin
    uut: entity work.tb_logic_expr
        port map (
            b3 => b3,
            b2 => b2,
            b1 => b1,
            b0 => b0,
            F  => F
        );

    process
    begin
        b3 <= '1'; b2 <= '1'; b1 <= '1'; b0 <= '1';
        wait for 10 ns;

        b3 <= '0'; b2 <= '0'; b1 <= '0'; b0 <= '1';
        wait for 10 ns;

        b3 <= '0'; b2 <= '1'; b1 <= '0'; b0 <= '1';
        wait for 10 ns;

        wait;
    end process;
end test;