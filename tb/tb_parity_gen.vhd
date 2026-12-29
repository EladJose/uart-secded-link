library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_parity_gen is
end entity;

architecture sim of tb_parity_gen is
  signal d : std_logic_vector(7 downto 0) := (others => '0');
  signal p : std_logic;
begin
  dut : entity work.parity_gen generic map (N => 8) port map (d => d, p => p);

  process
  begin
    d <= "00000001";
    wait for 10 ns;
    assert p = '1' report "parity of 00000001 should be 1" severity error;

    d <= "00000011";
    wait for 10 ns;
    assert p = '0' report "parity of 00000011 should be 0" severity error;

    -- TODO: replace with a loop over all 256 values
    report "tb_parity_gen finished";
    wait;
  end process;
end architecture;
