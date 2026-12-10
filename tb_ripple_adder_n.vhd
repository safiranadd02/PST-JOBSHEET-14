library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_ripple_adder_n is
end tb_ripple_adder_n;

architecture Behavioral of tb_ripple_adder_n is
    -- Sinyal N = 4
    signal a4, b4, sum4 : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal cin4, cout4  : STD_LOGIC := '0';

    -- Sinyal N = 8
    signal a8, b8, sum8 : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal cin8, cout8  : STD_LOGIC := '0';

    -- Sinyal N = 16
    signal a16, b16, sum16 : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal cin16, cout16   : STD_LOGIC := '0';
begin
    UUT_4: entity work.ripple_adder_n
        generic map (N => 4)
        port map (a => a4, b => b4, cin => cin4, sum => sum4, cout => cout4);

    UUT_8: entity work.ripple_adder_n
        generic map (N => 8)
        port map (a => a8, b => b8, cin => cin8, sum => sum8, cout => cout8);

    UUT_16: entity work.ripple_adder_n
        generic map (N => 16)
        port map (a => a16, b => b16, cin => cin16, sum => sum16, cout => cout16);

    stim_proc: process
    begin
        -- Uji 1: Penjumlahan normal
        a4 <= x"5"; b4 <= x"3"; cin4 <= '0';          -- 5 + 3 = 8
        a8 <= x"19"; b8 <= x"27"; cin8 <= '0';        -- 0x19 + 0x27 = 0x40
        a16 <= x"1234"; b16 <= x"1111"; cin16 <= '0'; -- 0x1234 + 0x1111 = 0x2345
        wait for 50 ns;

        assert (sum4 = x"8" and cout4 = '0') report "GAGAL N=4 Uji 1" severity error;
        assert (sum8 = x"40" and cout8 = '0') report "GAGAL N=8 Uji 1" severity error;
        assert (sum16 = x"2345" and cout16 = '0') report "GAGAL N=16 Uji 1" severity error;

        -- Uji 2: Penjumlahan menghasilkan carry-out (cout = '1')
        a4 <= x"F"; b4 <= x"0"; cin4 <= '1';          -- 0xF + 0 + 1 = 0x0 (cout=1)
        a8 <= x"FF"; b8 <= x"01"; cin8 <= '0';        -- 0xFF + 0x01 = 0x00 (cout=1)
        a16 <= x"FFFF"; b16 <= x"0001"; cin16 <= '0'; -- 0xFFFF + 0x0001 = 0x0000 (cout=1)
        wait for 50 ns;

        assert (sum4 = x"0" and cout4 = '1') report "GAGAL N=4 Uji 2" severity error;
        assert (sum8 = x"00" and cout8 = '1') report "GAGAL N=8 Uji 2" severity error;
        assert (sum16 = x"0000" and cout16 = '1') report "GAGAL N=16 Uji 2" severity error;

        assert false report "SIMULASI PROSEDUR 2 SELESAI: N=4, N=8, N=16 terverifikasi!" severity note;
        wait;
    end process;
end Behavioral;