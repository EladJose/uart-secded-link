library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity hamming74_dec is
  port (
    w    : in  std_logic_vector(1 to 7);
    m    : out std_logic_vector(1 to 4);
    synd : out std_logic_vector(2 downto 0);  -- C3 C2 C1
    err  : out std_logic
  );
end entity;

architecture rtl of hamming74_dec is
begin
  -- TODO: session 1
  m    <= (others => '0');
  synd <= (others => '0');
  err  <= '0';
end architecture;
