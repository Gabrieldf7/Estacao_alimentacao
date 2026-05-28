library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Divisor_Clock is
    generic ( CLK_FREQ : integer := 50000000 );
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;
        tick_1sec : out std_logic
    );
end Divisor_Clock;

architecture Comportamento of Divisor_Clock is
    signal contador : integer range 0 to CLK_FREQ - 1 := 0;
    signal prox_contador : integer range 0 to CLK_FREQ - 1;
begin
    prox_contador <= 0 when contador = (CLK_FREQ - 1) else contador + 1;

    process(clk, reset)
    begin
        if reset = '0' then
            contador <= 0;
            tick_1sec <= '0';
        elsif rising_edge(clk) then
            contador <= prox_contador;
            
            
            if contador = (CLK_FREQ - 1) then
                tick_1sec <= '1';
            else
                tick_1sec <= '0';
            end if;
            
        end if;
    end process;
end Comportamento;