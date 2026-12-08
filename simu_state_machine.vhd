
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity simu_state_machine is
end simu_state_machine;

architecture Behavioral of simu_state_machine is

component state_machine
port(
    CLK : in std_logic;
    RESET : in std_logic;
    A : in std_logic;
    B : in std_logic;
    S1 : out std_logic;
    S2 : out std_logic
);
end component;

    signal CLK_s : std_logic := '0';
    signal RESET_s : std_logic := '0';
    signal A_s : std_logic := '0';
    signal B_s : std_logic := '0';
    signal S1_s : std_logic;
    signal S2_s : std_logic;

    constant clock_period : time := 10 ns;

begin

-- Instanciation de la machine
DUT : state_machine port map (
    CLK_s, RESET_s, A_s, B_s, S1_s, S2_s
);

-- Processus de test
stimulus : process
begin

    RESET_s <= '1';
    A_s <= '0';
    B_s <= '0';

    wait for 20 ns;
    RESET_s <= '0';

    wait until rising_edge(CLK_s);
    wait for 2 ns;

    -- ETAT1 -> ETAT2
    A_s <= '1';
    B_s <= '0';
    wait for clock_period;

    -- ETAT2 -> ETAT3
    A_s <= '0';
    B_s <= '0';
    wait for clock_period;

    -- ETAT3 -> ETAT2
    A_s <= '1';
    B_s <= '0';
    wait for clock_period;

    -- ETAT2 -> ETAT4
    A_s <= '0';
    B_s <= '1';
    wait for clock_period;

    -- ETAT4 -> ETAT5
    A_s <= '0';
    B_s <= '0';
    wait for clock_period;

    -- ETAT5 -> ETAT1
    wait for clock_period;

    wait;

end process;

-- Génération de l'horloge
clocking : process
begin
    CLK_s <= '0';
    wait for clock_period/2;
    CLK_s <= '1';
    wait for clock_period/2;
end process;

end Behavioral;
