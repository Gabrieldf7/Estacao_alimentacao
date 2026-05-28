library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FSM_Alimentador is
    port (
        clk, reset, tick_1sec, hora_igual, btn_manual : in std_logic;
        servo, bomba, led_atuadores : out std_logic
    );
end FSM_Alimentador;

architecture Comportamento of FSM_Alimentador is
    type state_type is (ESPERA, ALIMENTAR, HIDRATAR, BLOQUEIO);
    signal estado_atual, prox_estado : state_type := ESPERA;
    signal cont_seg, prox_cont : integer range 0 to 60 := 0;
begin
    process(estado_atual, cont_seg, hora_igual, btn_manual, tick_1sec)
    begin
        prox_estado <= estado_atual;
        prox_cont   <= cont_seg;
        case estado_atual is
            when ESPERA =>
                if (hora_igual = '1' or btn_manual = '0') then
                    prox_estado <= ALIMENTAR; prox_cont <= 0;
                end if;
            when ALIMENTAR =>
                if tick_1sec = '1' then prox_cont <= cont_seg + 1; end if;
                if cont_seg >= 4 and tick_1sec = '1' then prox_estado <= HIDRATAR; prox_cont <= 0; end if;
            when HIDRATAR =>
                if tick_1sec = '1' then prox_cont <= cont_seg + 1; end if;
                if cont_seg >= 14 and tick_1sec = '1' then prox_estado <= BLOQUEIO; prox_cont <= 0; end if;
            when BLOQUEIO =>
                if tick_1sec = '1' then prox_cont <= cont_seg + 1; end if;
                if cont_seg >= 59 and tick_1sec = '1' then prox_estado <= ESPERA; prox_cont <= 0; end if;
        end case;
    end process;

    process(clk, reset)
    begin
        if reset = '0' then estado_atual <= ESPERA; cont_seg <= 0;
        elsif rising_edge(clk) then estado_atual <= prox_estado; cont_seg <= prox_cont;
        end if;
    end process;

    servo <= '1' when estado_atual = ALIMENTAR else '0';
    bomba <= '1' when estado_atual = HIDRATAR  else '0';
    led_atuadores <= '1' when (estado_atual = ALIMENTAR or estado_atual = HIDRATAR) else '0';
end Comportamento;