library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library work;
use work.bcd7seg_pkg.all;

entity seven_seg_driver is
    Port (
        sw  : in  STD_LOGIC_VECTOR (3 downto 0); -- Input BCD dari SW0..SW3
        an  : out STD_LOGIC_VECTOR (3 downto 0); -- Anoda Seven-Segment
        seg : out STD_LOGIC_VECTOR (6 downto 0)  -- Katoda Seven-Segment
    );
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is
begin
    an  <= "1110"; -- Aktifkan digit paling kanan (AN0)
    seg <= bcd_to_seg(sw);
end Behavioral;