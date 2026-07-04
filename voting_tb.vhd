library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity voting_tb is
end voting_tb;

architecture test of voting_tb is

component VotingMachine
    Port (
        clk     : in STD_LOGIC;
        reset   : in STD_LOGIC;
        voteA   : in STD_LOGIC;
        voteB   : in STD_LOGIC;
        countA  : out INTEGER range 0 to 15;
        countB  : out INTEGER range 0 to 15
    );
end component;

signal clk    : STD_LOGIC := '0';
signal reset  : STD_LOGIC := '0';
signal voteA  : STD_LOGIC := '0';
signal voteB  : STD_LOGIC := '0';

signal countA : INTEGER range 0 to 15;
signal countB : INTEGER range 0 to 15;

begin

uut: VotingMachine
port map(
    clk => clk,
    reset => reset,
    voteA => voteA,
    voteB => voteB,
    countA => countA,
    countB => countB
);

clk_process: process
begin
    while true loop
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end loop;
end process;

stimulus: process
begin

    reset <= '1';
    wait for 10 ns;
    reset <= '0';

    voteA <= '1';
    wait for 10 ns;
    voteA <= '0';

    voteB <= '1';
    wait for 10 ns;
    voteB <= '0';

    voteA <= '1';
    wait for 10 ns;
    voteA <= '0';

    wait;

end process;

end test;