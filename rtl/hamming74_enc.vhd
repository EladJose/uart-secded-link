library ieee;
use ieee.std_logic_1164.all;

entity hamming74_enc is
  port (
    m : in  std_logic_vector(1 to 4);   -- M1..M4
    c : out std_logic_vector(1 to 7)    -- P1 P2 M1 P3 M2 M3 M4
  );
end entity;

architecture rtl of hamming74_enc is
begin
  c <= (others => '0');  -- TODO: session 1
end architecture;
