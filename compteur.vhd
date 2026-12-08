----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 25.11.2026 16:27:09
-- Design Name: 
-- Module Name: compteur - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity compteur is
    port (
        EN : in std_logic;
        RESET : in std_logic;
        LOAD : in std_logic;
        D : in std_logic_vector (7 downto 0);
        Q: in std_logic_vector  (7 downto 0);
        CLK: in std_logic;
        UD in std_logic;
        
    
    );

end compteur;

architecture Behavioral of compteur is

signal registre : unsigned (7 downto 0);

begin
if (reset = '1' then compteur <= (others => '0');
elsif rising_edge(CLK) and CLK = 1
then

end if;
end Behavioral;
