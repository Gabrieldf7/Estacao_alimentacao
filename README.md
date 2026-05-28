# Estação de Alimentação Automática (Pet Feeder VHDL)

Um projeto desenvolvido em **VHDL** para uma Estação de Alimentação de pets utilizando uma placa FPGA. O sistema gerencia o tempo real (Relógio BCD), suporta a configuração de dois horários de alarme para alimentação, e utiliza uma Máquina de Estados Finito (FSM) para controlar o processo automatizado de despejo da ração e liberação de água (acionamento de servo motor e bomba d'água).

## 🚀 Funcionalidades

* **Relógio Digital (BCD)**: Contagem de tempo em horas e minutos, com suporte à configuração via chaves.
* **Alarmes Configuráveis**: Possui dois registradores de memória para agendar até dois horários de alimentação distintos.
* **Máquina de Estados do Alimentador (FSM)**:
  * `ESPERA`: Fica em modo de vigília aguardando o horário do alarme bater com o relógio ou aguarda uma ativação manual.
  * `ALIMENTAR`: Ativa a saída do servo (LED Verde 0) por 5 segundos para liberar a ração.
  * `HIDRATAR`: Ativa a saída da bomba d'água (LED Verde 1) por 10 segundos.
  * `BLOQUEIO`: Tempo de espera de segurança para evitar ativações repetidas acidentais.
* **Ajuste de Saturação (Clamping)**: Lógica implementada para evitar que o utilizador consiga inserir horários inválidos (ex: 25 horas ou 61 minutos).
* **Filtro de Debounce**: Integrado para que as chaves de pressão físicas funcionem sem problemas de ressalto (bouncing) mecânico.

## 📁 Estrutura de Arquivos

* `Estacao_Alimentacao.vhd`: Módulo principal (Top-Level) que interliga os demais componentes do projeto.
* `FSM_Alimentador.vhd`: Máquina de estados que controla a sequência e os tempos de alimentação/hidratação.
* `Relogio_BCD.vhd`: Implementa a lógica do relógio em formato Binary-Coded Decimal.
* `Divisor_Clock.vhd`: Transforma o sinal de _clock_ original da placa (50 MHz) em um pulso de 1 Hz (1 segundo).
* `Filtro_Debounce.vhd`: Lógica de anti-ressalto para o sinal dos botões.
* `Decodificador_7Seg.vhd`: Decodificador BCD para Display de 7 Segmentos.

## 🎛️ Mapeamento de Hardware sugerido

* **KEY[0]**: Reset (Zera o relógio e FSM).
* **KEY[1]**: Botão de ativação manual do alimentador.
* **KEY[2]**: Salva o horário que estiver nas Chaves no Alarme 1.
* **KEY[3]**: Salva o horário que estiver nas Chaves no Alarme 2.
* **SW[15 downto 0]**: Define o horário manual (Dezenas/Unidades de Horas e Minutos).
* **SW[16]**: Ativa o carregamento manual de hora no relógio (`load_en`).
* **SW[17]**: Alterna qual alarme está sendo exibido no visor de Alarmes.
* **HEX4 a HEX7**: Displays de 7 segmentos que exibem a **hora atual** do relógio.
* **HEX0 a HEX3**: Displays de 7 segmentos que exibem o **horário programado** do Alarme selecionado.
* **LEDG[0] e LEDG[1]**: Saídas simulando a atuação física do **Servo Motor** e **Bomba d'Água**.

## 🛠️ Tecnologias Utilizadas
* VHDL
* ModelSim / Intel Quartus Prime
