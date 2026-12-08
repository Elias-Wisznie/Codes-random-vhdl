
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity state_machine is
  Port (
    CLK : in std_logic;
    A : in std_logic;
    B : in std_logic;
    S1 : out std_logic;
    S2 : out std_logic;
    RESET : in std_logic;
    SEG : out std_logic_vector(0 to 6)
  );
end state_machine;

architecture Behavioral of state_machine is
    type LISTE_ETAT is (ETAT1, ETAT2, ETAT3, ETAT4, ETAT5);
    signal ETATi : LISTE_ETAT;

begin

    connection : process(CLK, RESET)
    begin
        if (RESET = '1') then
            ETATi <= ETAT1;
        elsif (CLK'event and CLK = '1') then

            case ETATi is

                when ETAT1 =>
                    if ((A = '1') and (B = '0')) then
                        ETATi <= ETAT2;
                    else
                        ETATi <= ETAT1;
                        SEG(1) <= '1';
                    end if;

                when ETAT2 =>
                    if ((A = '0') and (B = '1')) then
                        ETATi <= ETAT4;
                    elsif ((A = '0') and (B = '0')) then
                        ETATi <= ETAT3;
                    else
                        ETATi <= ETAT2;
                    end if;

                when ETAT3 =>
                    if ((A = '1') and (B = '0')) then
                        ETATi <= ETAT2;
                    elsif ((A = '1') and (B = '1')) then
                        ETATi <= ETAT1;
                    else
                        ETATi <= ETAT1;
                    end if;

                when ETAT4 =>
                    if ((A = '0') and (B = '0')) then
                        ETATi <= ETAT5;
                    else
                        ETATi <= ETAT4;
                    end if;

                when ETAT5 =>
                    ETATi <= ETAT1;

                when others =>
                    ETATi <= ETAT1;

            end case;
        end if;

    end process connection;

    act : process(ETATi)
    begin

        case ETATi is

            when ETAT1 =>
                S1 <= '0';
                S2 <= '0';

            when ETAT2 =>
                S1 <= '0';
                S2 <= '0';

            when ETAT3 =>
                S1 <= '1';
                S2 <= '0';

            when ETAT4 =>
                S1 <= '1';
                S2 <= '1';

            when ETAT5 =>
                S1 <= '0';
                S2 <= '0';

            when others =>
                S1 <= '0';
                S2 <= '0';

        end case;

    end process act;

end Behavioral;
