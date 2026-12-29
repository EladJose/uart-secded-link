library ieee;
use ieee.std_logic_1164.all;

entity parity_gen is
  generic (N : positive := 8);
  port (
    d : in  std_logic_vector(N-1 downto 0);
    p : out std_logic   -- even parity
  );
end entity;

architecture rtl of parity_gen is
begin
  p <= '0';  -- TODO: session 1
end architecture;
