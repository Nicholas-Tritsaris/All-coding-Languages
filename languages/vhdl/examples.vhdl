-- VHDL Example
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity HelloWorld is
  port (
    clk : in std_logic;
    output : out std_logic_vector(7 downto 0)
  );
end HelloWorld;

architecture behavior of HelloWorld is
begin
  process(clk)
  begin
    if rising_edge(clk) then
      output <= X"48"; -- 'H'
    end if;
  end process;
end behavior;

-- AND gate
entity AND_GATE is
  port (
    a : in std_logic;
    b : in std_logic;
    result : out std_logic
  );
end AND_GATE;

architecture logic of AND_GATE is
begin
  result <= a and b;
end logic;