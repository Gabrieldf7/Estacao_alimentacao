library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Relogio_BCD is
    port (
        clk, reset, tick_1sec, load_en : in  std_logic;
        carga_h_dez, carga_h_uni, carga_m_dez, carga_m_uni : in std_logic_vector(3 downto 0);
        hora_dez, hora_uni, min_dez, min_uni : out std_logic_vector(3 downto 0)
    );
end Relogio_BCD;

architecture Comportamento of Relogio_BCD is
    signal s_h_dez, s_h_uni, s_m_dez, s_m_uni : unsigned(3 downto 0) := (others => '0');
    signal prox_h_dez, prox_h_uni, prox_m_dez, prox_m_uni : unsigned(3 downto 0);
    signal s_segundos : integer range 0 to 59 := 0;
    signal prox_segundos : integer range 0 to 59;
    signal tick_1min : std_logic;
    signal en_m_dez, en_h_uni, en_h_dez, reseta_dia : std_logic;
begin
    prox_segundos <= 0 when (load_en = '1') else
                     0 when (s_segundos = 59 and tick_1sec = '1') else 
                     s_segundos + 1 when (tick_1sec = '1') else 
                     s_segundos;
                     
    tick_1min <= '1' when (s_segundos = 59 and tick_1sec = '1') else '0';

    en_m_dez   <= '1' when (s_m_uni = 9 and tick_1min = '1') else '0';
    en_h_uni   <= '1' when (s_m_dez = 5 and en_m_dez = '1')  else '0';
    en_h_dez   <= '1' when (s_h_uni = 9 and en_h_uni = '1')  else '0';
    reseta_dia <= '1' when (s_h_dez = 2 and s_h_uni = 3 and en_h_uni = '1') else '0';

    prox_m_uni <= unsigned(carga_m_uni) when (load_en = '1') else (others=>'0') when (en_m_dez = '1') else s_m_uni + 1 when (tick_1min = '1') else s_m_uni;
    prox_m_dez <= unsigned(carga_m_dez) when (load_en = '1') else (others=>'0') when (en_h_uni = '1') else s_m_dez + 1 when (en_m_dez = '1')  else s_m_dez;
    prox_h_uni <= unsigned(carga_h_uni) when (load_en = '1') else (others=>'0') when (reseta_dia = '1' or en_h_dez = '1') else s_h_uni + 1 when (en_h_uni = '1') else s_h_uni;
    prox_h_dez <= unsigned(carga_h_dez) when (load_en = '1') else (others=>'0') when (reseta_dia = '1') else s_h_dez + 1 when (en_h_dez = '1')  else s_h_dez;

    process(clk, reset)
    begin
        if reset = '0' then 
            s_h_dez <= (others=>'0'); s_h_uni <= (others=>'0');
            s_m_dez <= (others=>'0'); s_m_uni <= (others=>'0');
            s_segundos <= 0;
        elsif rising_edge(clk) then
            s_m_uni <= prox_m_uni; s_m_dez <= prox_m_dez;
            s_h_uni <= prox_h_uni; s_h_dez <= prox_h_dez;
            s_segundos <= prox_segundos;
        end if;
    end process;

    hora_dez <= std_logic_vector(s_h_dez); hora_uni <= std_logic_vector(s_h_uni);
    min_dez  <= std_logic_vector(s_m_dez); min_uni  <= std_logic_vector(s_m_uni);
end Comportamento;