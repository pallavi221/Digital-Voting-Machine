library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity VotingMachine is
    Port (
        clk     : in STD_LOGIC;
        reset   : in STD_LOGIC;
        voteA   : in STD_LOGIC;
        voteB   : in STD_LOGIC;
        countA  : out INTEGER range 0 to 15;
        countB  : out INTEGER range 0 to 15
    );
end VotingMachine;

architecture Behavioral of VotingMachine is

signal votesA : INTEGER range 0 to 15 := 0;
signal votesB : INTEGER range 0 to 15 := 0;

begin

process(clk, reset)
begin

    if reset = '1' then
        votesA <= 0;
        votesB <= 0;

    elsif rising_edge(clk) then

        if voteA = '1' then
            votesA <= votesA + 1;

        elsif voteB = '1' then
            votesB <= votesB + 1;

        end if;

    end if;

end process;

countA <= votesA;
countB <= votesB;

end Behavioral;