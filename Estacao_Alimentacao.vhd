library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Estacao_Alimentacao is
    port (
        CLOCK_50 : in  std_logic; 
        KEY      : in  std_logic_vector(3 downto 0);
        SW       : in  std_logic_vector(17 downto 0);
        LEDR     : out std_logic_vector(1 downto 0);  
        
        -- Substituímos os pinos abstratos pelo nome real dos LEDs Verdes da placa
        LEDG     : out std_logic_vector(8 downto 0); 
        
        HEX7, HEX6, HEX5, HEX4 : out std_logic_vector(6 downto 0);
        HEX3, HEX2, HEX1, HEX0 : out std_logic_vector(6 downto 0)
    );
end Estacao_Alimentacao;

architecture Estrutural of Estacao_Alimentacao is
    signal tick_1s, btn_limpo : std_logic;
    signal h_dez, h_uni, m_dez, m_uni : std_logic_vector(3 downto 0);
    signal min_d_limpo, min_u_limpo, hr_d_limpo, hr_u_limpo : std_logic_vector(3 downto 0);
    signal sw_formatado : std_logic_vector(15 downto 0);
    signal reg_al1, reg_al2 : std_logic_vector(15 downto 0) := (others => '1');
    signal flag_hora_igual, comp1, comp2 : std_logic;
    signal alarme_visor : std_logic_vector(15 downto 0);
begin
    
    -- Mantém os LEDs verdes de 2 até 8 desligados, pois só vamos usar o 0 e o 1
    LEDG(8 downto 2) <= (others => '0');

    -- Lógica de Saturação (Clamping) para evitar erros do utilizador
    min_d_limpo <= "0101" when unsigned('0' & SW(6 downto 4)) > 5 else ('0' & SW(6 downto 4));
    min_u_limpo <= "1001" when unsigned(SW(3 downto 0)) > 9 else SW(3 downto 0);
    hr_d_limpo <= "0010" when unsigned("00" & SW(12 downto 11)) > 2 else ("00" & SW(12 downto 11));
    hr_u_limpo <= "0011" when (hr_d_limpo = "0010" and unsigned(SW(10 downto 7)) > 3) else
                  "1001" when unsigned(SW(10 downto 7)) > 9 else
                  SW(10 downto 7);

    sw_formatado <= hr_d_limpo & hr_u_limpo & min_d_limpo & min_u_limpo;

    -- Registadores de Memória para os 2 horários
    process(CLOCK_50)
    begin
        if rising_edge(CLOCK_50) then
            if KEY(2) = '0' then reg_al1 <= sw_formatado; end if;
            if KEY(3) = '0' then reg_al2 <= sw_formatado; end if;
        end if;
    end process;

    -- Comparador Duplo e Multiplexador do Visor
    comp1 <= '1' when (h_dez & h_uni & m_dez & m_uni = reg_al1) else '0';
    comp2 <= '1' when (h_dez & h_uni & m_dez & m_uni = reg_al2) else '0';
    flag_hora_igual <= comp1 or comp2;
    alarme_visor    <= reg_al1 when SW(17) = '0' else reg_al2;

    -- Instanciações dos Módulos
    U1: entity work.Divisor_Clock generic map(50000000) port map(CLOCK_50, KEY(0), tick_1s);
    
    U2: entity work.Relogio_BCD port map(
        clk => CLOCK_50, reset => KEY(0), tick_1sec => tick_1s,
        load_en => SW(16),
        carga_h_dez => sw_formatado(15 downto 12),
        carga_h_uni => sw_formatado(11 downto 8),
        carga_m_dez => sw_formatado(7 downto 4),
        carga_m_uni => sw_formatado(3 downto 0),
        hora_dez => h_dez, hora_uni => h_uni, min_dez => m_dez, min_uni => m_uni
    );
    
    U3: entity work.Filtro_Debounce port map(CLOCK_50, KEY(1), btn_limpo);
    
    -- O servo liga o LED Verde 0, e a bomba liga o LED Verde 1!
    U4: entity work.FSM_Alimentador port map(
        clk => CLOCK_50, reset => KEY(0), tick_1sec => tick_1s, 
        hora_igual => flag_hora_igual, btn_manual => btn_limpo, 
        servo => LEDG(0), bomba => LEDG(1), led_atuadores => LEDR(1)
    );

    -- Mapeamento dos Displays
    D1: entity work.Decodificador_7Seg port map(h_dez, HEX7);
    D2: entity work.Decodificador_7Seg port map(h_uni, HEX6);
    D3: entity work.Decodificador_7Seg port map(m_dez, HEX5);
    D4: entity work.Decodificador_7Seg port map(m_uni, HEX4);
    D5: entity work.Decodificador_7Seg port map(alarme_visor(15 downto 12), HEX3);
    D6: entity work.Decodificador_7Seg port map(alarme_visor(11 downto 8),  HEX2);
    D7: entity work.Decodificador_7Seg port map(alarme_visor(7 downto 4),   HEX1);
    D8: entity work.Decodificador_7Seg port map(alarme_visor(3 downto 0),   HEX0);

    LEDR(0) <= '1' when KEY(0) = '1' else '0';
end Estrutural;