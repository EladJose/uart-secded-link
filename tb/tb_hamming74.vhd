library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_hamming74 is
end entity;

architecture sim of tb_hamming74 is
  signal m, m_out : std_logic_vector(1 to 4) := (others => '0');
  signal c, w     : std_logic_vector(1 to 7);
  signal flip     : std_logic_vector(1 to 7) := (others => '0');
  signal synd     : std_logic_vector(2 downto 0);
  signal err      : std_logic;
begin
  enc : entity work.hamming74_enc port map (m => m, c => c);
  w <= c xor flip;  -- error injection
  dec : entity work.hamming74_dec
    port map (w => w, m => m_out, synd => synd, err => err);

  process
  begin
    -- One case from the summary: data 1011, bit 5 flipped
    m    <= "1011";
    flip <= "0000100";
    wait for 10 ns;
    assert c = "0110011"  report "encoder: wrong code word" severity error;
    assert synd = "101"   report "decoder: wrong syndrome"  severity error;
    assert m_out = "1011" report "decoder: data not fixed"  severity error;
    assert err = '1'      report "decoder: err not set"     severity error;

    -- TODO: loop over all 16 data values x 8 cases (no error + 7 positions)
    report "tb_hamming74 finished";
    wait;
  end process;
end architecture;
