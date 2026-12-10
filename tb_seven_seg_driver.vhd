library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library work;
use work.bcd7seg_pkg.all;

entity tb_seven_seg_driver is
end tb_seven_seg_driver;

architecture Behavioral of tb_seven_seg_driver is
    signal sw       : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal an       : STD_LOGIC_VECTOR(3 downto 0);
    signal seg      : STD_LOGIC_VECTOR(6 downto 0);
    signal bcd_back : STD_LOGIC_VECTOR(3 downto 0);
begin
    uut: entity work.seven_seg_driver
        port map (sw => sw, an => an, seg => seg);

    -- Mengonversi balik keluaran segmen menjadi digit BCD 4-bit
    bcd_back <= seg_to_bcd(seg);

    stim_proc: process
    begin
        for i in 0 to 9 loop
            sw <= STD_LOGIC_VECTOR(to_unsigned(i, 4));
            wait for 20 ns;
            assert (bcd_back = sw)
                report "GAGAL seg_to_bcd pada digit " & integer'image(i) severity error;
        end loop;

        assert false report "SIMULASI TUGAS 1 SELESAI: Fungsi seg_to_bcd terverifikasi!" severity note;
        wait;
    end process;
end Behavioral;