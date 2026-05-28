library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Filtro_Debounce is
    generic ( TEMPO_DEBOUNCE : integer := 1000000 );
    port (
        clk, btn_in : in  std_logic;
        btn_out     : out std_logic  
    );
end Filtro_Debounce;

architecture Comportamento of Filtro_Debounce is
    signal contador : integer range 0 to TEMPO_DEBOUNCE := 0;
    signal estado_btn : std_logic := '1'; 
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if btn_in /= estado_btn then
                if contador >= TEMPO_DEBOUNCE then
                    estado_btn <= btn_in;
                    contador <= 0;
                else
                    contador <= contador + 1;
                end if;
            else
                contador <= 0;
            end if;
        end if;
    end process;
    btn_out <= estado_btn;
end Comportamento;