-- Copyright (C) 2020  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 20.1.1 Build 720 11/11/2020 SJ Lite Edition"

-- DATE "04/27/2026 13:40:11"

-- 
-- Device: Altera EP4CE115F29C7 Package FBGA780
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_ASDO_DATA1~	=>  Location: PIN_F4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_FLASH_nCE_nCSO~	=>  Location: PIN_E2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DCLK~	=>  Location: PIN_P3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_DATA0~	=>  Location: PIN_N7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCEO~	=>  Location: PIN_P28,	 I/O Standard: 2.5 V,	 Current Strength: 8mA


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~padout\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~padout\ : std_logic;
SIGNAL \~ALTERA_DATA0~~padout\ : std_logic;
SIGNAL \~ALTERA_ASDO_DATA1~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_FLASH_nCE_nCSO~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_DATA0~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	Estacao_Alimentacao IS
    PORT (
	CLOCK_50 : IN std_logic;
	KEY : IN std_logic_vector(3 DOWNTO 0);
	SW : IN std_logic_vector(17 DOWNTO 0);
	LEDR : OUT std_logic_vector(1 DOWNTO 0);
	LEDG : OUT std_logic_vector(8 DOWNTO 0);
	HEX7 : OUT std_logic_vector(6 DOWNTO 0);
	HEX6 : OUT std_logic_vector(6 DOWNTO 0);
	HEX5 : OUT std_logic_vector(6 DOWNTO 0);
	HEX4 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0)
	);
END Estacao_Alimentacao;

-- Design Ports Information
-- SW[13]	=>  Location: PIN_AA24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[14]	=>  Location: PIN_AA23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[15]	=>  Location: PIN_AA22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[0]	=>  Location: PIN_G19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDR[1]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[0]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[1]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[2]	=>  Location: PIN_E25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[3]	=>  Location: PIN_E24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[4]	=>  Location: PIN_H21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[5]	=>  Location: PIN_G20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[6]	=>  Location: PIN_G22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[7]	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LEDG[8]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[0]	=>  Location: PIN_AD17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[1]	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[2]	=>  Location: PIN_AG17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[3]	=>  Location: PIN_AH17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[4]	=>  Location: PIN_AF17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[5]	=>  Location: PIN_AG18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX7[6]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[0]	=>  Location: PIN_AA17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[1]	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[2]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[3]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[4]	=>  Location: PIN_AB15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[5]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX6[6]	=>  Location: PIN_AC17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[0]	=>  Location: PIN_AD18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[1]	=>  Location: PIN_AC18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[2]	=>  Location: PIN_AB18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[3]	=>  Location: PIN_AH19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[4]	=>  Location: PIN_AG19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[5]	=>  Location: PIN_AF18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[6]	=>  Location: PIN_AH18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[0]	=>  Location: PIN_AB19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[1]	=>  Location: PIN_AA19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[2]	=>  Location: PIN_AG21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[3]	=>  Location: PIN_AH21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[4]	=>  Location: PIN_AE19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[5]	=>  Location: PIN_AF19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[6]	=>  Location: PIN_AE18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_V21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_U21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_AB20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_AA21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_AD24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_AF23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_Y19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_AA25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_AA26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_Y25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_W26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_Y26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_W27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_W28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_M24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_Y22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_W21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_W22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_W25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_U23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_U24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_F22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_L26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_L25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_J22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_H22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[0]	=>  Location: PIN_M23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[17]	=>  Location: PIN_Y23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50	=>  Location: PIN_Y2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[16]	=>  Location: PIN_Y24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[11]	=>  Location: PIN_AB24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[12]	=>  Location: PIN_AB23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_AB26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_AC25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_AB25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[10]	=>  Location: PIN_AC24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_AC26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_AD26,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_AB28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_AD27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[1]	=>  Location: PIN_AC28,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AC27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[2]	=>  Location: PIN_N21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[3]	=>  Location: PIN_R24,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- KEY[1]	=>  Location: PIN_M21,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF Estacao_Alimentacao IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK_50 : std_logic;
SIGNAL ww_KEY : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_SW : std_logic_vector(17 DOWNTO 0);
SIGNAL ww_LEDR : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_LEDG : std_logic_vector(8 DOWNTO 0);
SIGNAL ww_HEX7 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX6 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX5 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX4 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL \CLOCK_50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \SW[13]~input_o\ : std_logic;
SIGNAL \SW[14]~input_o\ : std_logic;
SIGNAL \SW[15]~input_o\ : std_logic;
SIGNAL \LEDR[0]~output_o\ : std_logic;
SIGNAL \LEDR[1]~output_o\ : std_logic;
SIGNAL \LEDG[0]~output_o\ : std_logic;
SIGNAL \LEDG[1]~output_o\ : std_logic;
SIGNAL \LEDG[2]~output_o\ : std_logic;
SIGNAL \LEDG[3]~output_o\ : std_logic;
SIGNAL \LEDG[4]~output_o\ : std_logic;
SIGNAL \LEDG[5]~output_o\ : std_logic;
SIGNAL \LEDG[6]~output_o\ : std_logic;
SIGNAL \LEDG[7]~output_o\ : std_logic;
SIGNAL \LEDG[8]~output_o\ : std_logic;
SIGNAL \HEX7[0]~output_o\ : std_logic;
SIGNAL \HEX7[1]~output_o\ : std_logic;
SIGNAL \HEX7[2]~output_o\ : std_logic;
SIGNAL \HEX7[3]~output_o\ : std_logic;
SIGNAL \HEX7[4]~output_o\ : std_logic;
SIGNAL \HEX7[5]~output_o\ : std_logic;
SIGNAL \HEX7[6]~output_o\ : std_logic;
SIGNAL \HEX6[0]~output_o\ : std_logic;
SIGNAL \HEX6[1]~output_o\ : std_logic;
SIGNAL \HEX6[2]~output_o\ : std_logic;
SIGNAL \HEX6[3]~output_o\ : std_logic;
SIGNAL \HEX6[4]~output_o\ : std_logic;
SIGNAL \HEX6[5]~output_o\ : std_logic;
SIGNAL \HEX6[6]~output_o\ : std_logic;
SIGNAL \HEX5[0]~output_o\ : std_logic;
SIGNAL \HEX5[1]~output_o\ : std_logic;
SIGNAL \HEX5[2]~output_o\ : std_logic;
SIGNAL \HEX5[3]~output_o\ : std_logic;
SIGNAL \HEX5[4]~output_o\ : std_logic;
SIGNAL \HEX5[5]~output_o\ : std_logic;
SIGNAL \HEX5[6]~output_o\ : std_logic;
SIGNAL \HEX4[0]~output_o\ : std_logic;
SIGNAL \HEX4[1]~output_o\ : std_logic;
SIGNAL \HEX4[2]~output_o\ : std_logic;
SIGNAL \HEX4[3]~output_o\ : std_logic;
SIGNAL \HEX4[4]~output_o\ : std_logic;
SIGNAL \HEX4[5]~output_o\ : std_logic;
SIGNAL \HEX4[6]~output_o\ : std_logic;
SIGNAL \HEX3[0]~output_o\ : std_logic;
SIGNAL \HEX3[1]~output_o\ : std_logic;
SIGNAL \HEX3[2]~output_o\ : std_logic;
SIGNAL \HEX3[3]~output_o\ : std_logic;
SIGNAL \HEX3[4]~output_o\ : std_logic;
SIGNAL \HEX3[5]~output_o\ : std_logic;
SIGNAL \HEX3[6]~output_o\ : std_logic;
SIGNAL \HEX2[0]~output_o\ : std_logic;
SIGNAL \HEX2[1]~output_o\ : std_logic;
SIGNAL \HEX2[2]~output_o\ : std_logic;
SIGNAL \HEX2[3]~output_o\ : std_logic;
SIGNAL \HEX2[4]~output_o\ : std_logic;
SIGNAL \HEX2[5]~output_o\ : std_logic;
SIGNAL \HEX2[6]~output_o\ : std_logic;
SIGNAL \HEX1[0]~output_o\ : std_logic;
SIGNAL \HEX1[1]~output_o\ : std_logic;
SIGNAL \HEX1[2]~output_o\ : std_logic;
SIGNAL \HEX1[3]~output_o\ : std_logic;
SIGNAL \HEX1[4]~output_o\ : std_logic;
SIGNAL \HEX1[5]~output_o\ : std_logic;
SIGNAL \HEX1[6]~output_o\ : std_logic;
SIGNAL \HEX0[0]~output_o\ : std_logic;
SIGNAL \HEX0[1]~output_o\ : std_logic;
SIGNAL \HEX0[2]~output_o\ : std_logic;
SIGNAL \HEX0[3]~output_o\ : std_logic;
SIGNAL \HEX0[4]~output_o\ : std_logic;
SIGNAL \HEX0[5]~output_o\ : std_logic;
SIGNAL \HEX0[6]~output_o\ : std_logic;
SIGNAL \KEY[0]~input_o\ : std_logic;
SIGNAL \CLOCK_50~input_o\ : std_logic;
SIGNAL \CLOCK_50~inputclkctrl_outclk\ : std_logic;
SIGNAL \U1|Add0~0_combout\ : std_logic;
SIGNAL \U1|Add0~1\ : std_logic;
SIGNAL \U1|Add0~2_combout\ : std_logic;
SIGNAL \U1|Add0~3\ : std_logic;
SIGNAL \U1|Add0~4_combout\ : std_logic;
SIGNAL \U1|Add0~5\ : std_logic;
SIGNAL \U1|Add0~6_combout\ : std_logic;
SIGNAL \U1|Add0~7\ : std_logic;
SIGNAL \U1|Add0~8_combout\ : std_logic;
SIGNAL \U1|Add0~9\ : std_logic;
SIGNAL \U1|Add0~10_combout\ : std_logic;
SIGNAL \U1|Equal0~6_combout\ : std_logic;
SIGNAL \U1|Add0~11\ : std_logic;
SIGNAL \U1|Add0~12_combout\ : std_logic;
SIGNAL \U1|Add0~13\ : std_logic;
SIGNAL \U1|Add0~14_combout\ : std_logic;
SIGNAL \U1|prox_contador[7]~11_combout\ : std_logic;
SIGNAL \U1|Add0~15\ : std_logic;
SIGNAL \U1|Add0~16_combout\ : std_logic;
SIGNAL \U1|Add0~17\ : std_logic;
SIGNAL \U1|Add0~18_combout\ : std_logic;
SIGNAL \U1|Equal0~5_combout\ : std_logic;
SIGNAL \U1|Equal0~7_combout\ : std_logic;
SIGNAL \U1|Add0~19\ : std_logic;
SIGNAL \U1|Add0~20_combout\ : std_logic;
SIGNAL \U1|Add0~21\ : std_logic;
SIGNAL \U1|Add0~22_combout\ : std_logic;
SIGNAL \U1|Add0~23\ : std_logic;
SIGNAL \U1|Add0~24_combout\ : std_logic;
SIGNAL \U1|prox_contador[12]~10_combout\ : std_logic;
SIGNAL \U1|Add0~25\ : std_logic;
SIGNAL \U1|Add0~26_combout\ : std_logic;
SIGNAL \U1|prox_contador[13]~9_combout\ : std_logic;
SIGNAL \U1|Add0~27\ : std_logic;
SIGNAL \U1|Add0~28_combout\ : std_logic;
SIGNAL \U1|prox_contador[14]~8_combout\ : std_logic;
SIGNAL \U1|Add0~29\ : std_logic;
SIGNAL \U1|Add0~30_combout\ : std_logic;
SIGNAL \U1|prox_contador[15]~7_combout\ : std_logic;
SIGNAL \U1|Add0~31\ : std_logic;
SIGNAL \U1|Add0~32_combout\ : std_logic;
SIGNAL \U1|Add0~33\ : std_logic;
SIGNAL \U1|Add0~34_combout\ : std_logic;
SIGNAL \U1|prox_contador[17]~6_combout\ : std_logic;
SIGNAL \U1|Equal0~2_combout\ : std_logic;
SIGNAL \U1|Add0~35\ : std_logic;
SIGNAL \U1|Add0~36_combout\ : std_logic;
SIGNAL \U1|Add0~37\ : std_logic;
SIGNAL \U1|Add0~38_combout\ : std_logic;
SIGNAL \U1|prox_contador[19]~5_combout\ : std_logic;
SIGNAL \U1|Add0~39\ : std_logic;
SIGNAL \U1|Add0~40_combout\ : std_logic;
SIGNAL \U1|prox_contador[20]~4_combout\ : std_logic;
SIGNAL \U1|Add0~41\ : std_logic;
SIGNAL \U1|Add0~42_combout\ : std_logic;
SIGNAL \U1|prox_contador[21]~3_combout\ : std_logic;
SIGNAL \U1|Equal0~1_combout\ : std_logic;
SIGNAL \U1|Add0~43\ : std_logic;
SIGNAL \U1|Add0~44_combout\ : std_logic;
SIGNAL \U1|prox_contador[22]~2_combout\ : std_logic;
SIGNAL \U1|Add0~45\ : std_logic;
SIGNAL \U1|Add0~46_combout\ : std_logic;
SIGNAL \U1|prox_contador[23]~1_combout\ : std_logic;
SIGNAL \U1|Add0~47\ : std_logic;
SIGNAL \U1|Add0~48_combout\ : std_logic;
SIGNAL \U1|Add0~49\ : std_logic;
SIGNAL \U1|Add0~50_combout\ : std_logic;
SIGNAL \U1|prox_contador[25]~0_combout\ : std_logic;
SIGNAL \U1|Equal0~0_combout\ : std_logic;
SIGNAL \U1|Equal0~3_combout\ : std_logic;
SIGNAL \U1|Equal0~4_combout\ : std_logic;
SIGNAL \U1|Equal0~8_combout\ : std_logic;
SIGNAL \U1|tick_1sec~q\ : std_logic;
SIGNAL \U4|cont_seg[0]~6_combout\ : std_logic;
SIGNAL \SW[12]~input_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \SW[10]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \sw_formatado[9]~2_combout\ : std_logic;
SIGNAL \KEY[2]~input_o\ : std_logic;
SIGNAL \sw_formatado[11]~0_combout\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \sw_formatado[8]~1_combout\ : std_logic;
SIGNAL \reg_al1[8]~feeder_combout\ : std_logic;
SIGNAL \SW[16]~input_o\ : std_logic;
SIGNAL \U2|Add3~0_combout\ : std_logic;
SIGNAL \U2|prox_h_uni[1]~1_combout\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \U2|s_segundos[0]~6_combout\ : std_logic;
SIGNAL \U2|s_segundos[1]~9\ : std_logic;
SIGNAL \U2|s_segundos[2]~10_combout\ : std_logic;
SIGNAL \U2|s_segundos[2]~11\ : std_logic;
SIGNAL \U2|s_segundos[3]~12_combout\ : std_logic;
SIGNAL \U2|s_segundos[3]~13\ : std_logic;
SIGNAL \U2|s_segundos[4]~14_combout\ : std_logic;
SIGNAL \U2|s_segundos[4]~15\ : std_logic;
SIGNAL \U2|s_segundos[5]~16_combout\ : std_logic;
SIGNAL \U2|tick_1min~1_combout\ : std_logic;
SIGNAL \U2|s_m_uni[0]~0_combout\ : std_logic;
SIGNAL \U2|s_segundos[0]~7\ : std_logic;
SIGNAL \U2|s_segundos[1]~8_combout\ : std_logic;
SIGNAL \U2|tick_1min~0_combout\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \sw_formatado[0]~7_combout\ : std_logic;
SIGNAL \U2|s_m_uni[0]~1_combout\ : std_logic;
SIGNAL \sw_formatado[1]~8_combout\ : std_logic;
SIGNAL \U2|s_m_uni[1]~2_combout\ : std_logic;
SIGNAL \U2|s_m_uni[3]~3_combout\ : std_logic;
SIGNAL \U2|s_m_uni[1]~4_combout\ : std_logic;
SIGNAL \U2|Add1~0_combout\ : std_logic;
SIGNAL \sw_formatado[2]~9_combout\ : std_logic;
SIGNAL \U2|s_m_uni[2]~5_combout\ : std_logic;
SIGNAL \U2|s_m_uni[2]~6_combout\ : std_logic;
SIGNAL \U2|Add1~1_combout\ : std_logic;
SIGNAL \U2|s_m_uni[3]~7_combout\ : std_logic;
SIGNAL \U2|s_m_uni[3]~8_combout\ : std_logic;
SIGNAL \U2|en_m_dez~0_combout\ : std_logic;
SIGNAL \U2|en_m_dez~combout\ : std_logic;
SIGNAL \U2|s_m_dez[2]~4_combout\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \sw_formatado[4]~5_combout\ : std_logic;
SIGNAL \U2|s_m_dez[0]~0_combout\ : std_logic;
SIGNAL \sw_formatado[5]~6_combout\ : std_logic;
SIGNAL \U2|s_m_dez[1]~1_combout\ : std_logic;
SIGNAL \U2|s_m_dez[1]~2_combout\ : std_logic;
SIGNAL \U2|s_m_dez[1]~3_combout\ : std_logic;
SIGNAL \U2|Add2~0_combout\ : std_logic;
SIGNAL \U2|s_m_dez[2]~5_combout\ : std_logic;
SIGNAL \U2|prox_m_dez~0_combout\ : std_logic;
SIGNAL \U2|en_h_uni~0_combout\ : std_logic;
SIGNAL \U2|en_h_uni~combout\ : std_logic;
SIGNAL \U2|s_h_uni[0]~0_combout\ : std_logic;
SIGNAL \sw_formatado[10]~3_combout\ : std_logic;
SIGNAL \U2|Add3~1_combout\ : std_logic;
SIGNAL \U2|prox_h_uni[2]~2_combout\ : std_logic;
SIGNAL \sw_formatado[11]~4_combout\ : std_logic;
SIGNAL \U2|Add3~2_combout\ : std_logic;
SIGNAL \U2|prox_h_uni[3]~3_combout\ : std_logic;
SIGNAL \U2|Equal3~0_combout\ : std_logic;
SIGNAL \U2|s_h_dez[0]~1_combout\ : std_logic;
SIGNAL \SW[11]~input_o\ : std_logic;
SIGNAL \U2|s_h_dez[0]~0_combout\ : std_logic;
SIGNAL \U2|s_h_dez[0]~2_combout\ : std_logic;
SIGNAL \U2|s_h_dez[0]~3_combout\ : std_logic;
SIGNAL \U2|s_h_dez[1]~4_combout\ : std_logic;
SIGNAL \U2|s_h_dez[1]~5_combout\ : std_logic;
SIGNAL \U2|Add4~0_combout\ : std_logic;
SIGNAL \U2|s_h_dez[2]~6_combout\ : std_logic;
SIGNAL \U2|s_h_dez[2]~7_combout\ : std_logic;
SIGNAL \U2|Add4~1_combout\ : std_logic;
SIGNAL \U2|s_h_dez[3]~8_combout\ : std_logic;
SIGNAL \U2|reseta_dia~1_combout\ : std_logic;
SIGNAL \U2|reseta_dia~0_combout\ : std_logic;
SIGNAL \U2|reseta_dia~2_combout\ : std_logic;
SIGNAL \U2|s_h_dez[0]~9_combout\ : std_logic;
SIGNAL \U2|prox_h_uni[0]~0_combout\ : std_logic;
SIGNAL \Equal1~5_combout\ : std_logic;
SIGNAL \reg_al1[14]~feeder_combout\ : std_logic;
SIGNAL \sw_formatado[12]~10_combout\ : std_logic;
SIGNAL \reg_al1[13]~1_combout\ : std_logic;
SIGNAL \Equal1~7_combout\ : std_logic;
SIGNAL \Equal1~8_combout\ : std_logic;
SIGNAL \Equal1~6_combout\ : std_logic;
SIGNAL \reg_al1[3]~12_combout\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \Equal1~2_combout\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \reg_al1[6]~8_combout\ : std_logic;
SIGNAL \Equal1~3_combout\ : std_logic;
SIGNAL \Equal1~4_combout\ : std_logic;
SIGNAL \Equal1~9_combout\ : std_logic;
SIGNAL \KEY[1]~input_o\ : std_logic;
SIGNAL \U3|contador[0]~20_combout\ : std_logic;
SIGNAL \U3|contador[1]~52_combout\ : std_logic;
SIGNAL \U3|contador[0]~21\ : std_logic;
SIGNAL \U3|contador[1]~22_combout\ : std_logic;
SIGNAL \U3|contador[1]~23\ : std_logic;
SIGNAL \U3|contador[2]~24_combout\ : std_logic;
SIGNAL \U3|contador[2]~25\ : std_logic;
SIGNAL \U3|contador[3]~26_combout\ : std_logic;
SIGNAL \U3|contador[3]~27\ : std_logic;
SIGNAL \U3|contador[4]~28_combout\ : std_logic;
SIGNAL \U3|contador[4]~29\ : std_logic;
SIGNAL \U3|contador[5]~30_combout\ : std_logic;
SIGNAL \U3|contador[5]~31\ : std_logic;
SIGNAL \U3|contador[6]~32_combout\ : std_logic;
SIGNAL \U3|contador[6]~33\ : std_logic;
SIGNAL \U3|contador[7]~34_combout\ : std_logic;
SIGNAL \U3|contador[7]~35\ : std_logic;
SIGNAL \U3|contador[8]~36_combout\ : std_logic;
SIGNAL \U3|contador[8]~37\ : std_logic;
SIGNAL \U3|contador[9]~38_combout\ : std_logic;
SIGNAL \U3|contador[9]~39\ : std_logic;
SIGNAL \U3|contador[10]~40_combout\ : std_logic;
SIGNAL \U3|contador[10]~41\ : std_logic;
SIGNAL \U3|contador[11]~42_combout\ : std_logic;
SIGNAL \U3|contador[11]~43\ : std_logic;
SIGNAL \U3|contador[12]~44_combout\ : std_logic;
SIGNAL \U3|contador[12]~45\ : std_logic;
SIGNAL \U3|contador[13]~46_combout\ : std_logic;
SIGNAL \U3|contador[13]~47\ : std_logic;
SIGNAL \U3|contador[14]~48_combout\ : std_logic;
SIGNAL \U3|contador[14]~49\ : std_logic;
SIGNAL \U3|contador[15]~50_combout\ : std_logic;
SIGNAL \U3|contador[15]~51\ : std_logic;
SIGNAL \U3|contador[16]~53_combout\ : std_logic;
SIGNAL \U3|contador[16]~54\ : std_logic;
SIGNAL \U3|contador[17]~55_combout\ : std_logic;
SIGNAL \U3|contador[17]~56\ : std_logic;
SIGNAL \U3|contador[18]~57_combout\ : std_logic;
SIGNAL \U3|contador[18]~58\ : std_logic;
SIGNAL \U3|contador[19]~59_combout\ : std_logic;
SIGNAL \U3|LessThan0~2_combout\ : std_logic;
SIGNAL \U3|LessThan0~0_combout\ : std_logic;
SIGNAL \U3|LessThan0~1_combout\ : std_logic;
SIGNAL \U3|LessThan0~3_combout\ : std_logic;
SIGNAL \U3|LessThan0~4_combout\ : std_logic;
SIGNAL \U3|estado_btn~0_combout\ : std_logic;
SIGNAL \U3|estado_btn~q\ : std_logic;
SIGNAL \reg_al2[10]~feeder_combout\ : std_logic;
SIGNAL \KEY[3]~input_o\ : std_logic;
SIGNAL \Equal2~6_combout\ : std_logic;
SIGNAL \reg_al2[8]~feeder_combout\ : std_logic;
SIGNAL \Equal2~5_combout\ : std_logic;
SIGNAL \Equal2~2_combout\ : std_logic;
SIGNAL \reg_al2[3]~12_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \reg_al2[14]~feeder_combout\ : std_logic;
SIGNAL \reg_al2[6]~8_combout\ : std_logic;
SIGNAL \Equal2~3_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Equal2~4_combout\ : std_logic;
SIGNAL \reg_al2[13]~1_combout\ : std_logic;
SIGNAL \Equal2~7_combout\ : std_logic;
SIGNAL \Equal2~8_combout\ : std_logic;
SIGNAL \Equal2~9_combout\ : std_logic;
SIGNAL \U4|process_0~0_combout\ : std_logic;
SIGNAL \U4|Selector0~0_combout\ : std_logic;
SIGNAL \U4|estado_atual.ESPERA~q\ : std_logic;
SIGNAL \U4|cont_seg[1]~9\ : std_logic;
SIGNAL \U4|cont_seg[2]~14_combout\ : std_logic;
SIGNAL \U4|cont_seg[3]~13_combout\ : std_logic;
SIGNAL \U4|cont_seg[2]~15\ : std_logic;
SIGNAL \U4|cont_seg[3]~16_combout\ : std_logic;
SIGNAL \U4|cont_seg[3]~17\ : std_logic;
SIGNAL \U4|cont_seg[4]~18_combout\ : std_logic;
SIGNAL \U4|cont_seg[4]~19\ : std_logic;
SIGNAL \U4|cont_seg[5]~20_combout\ : std_logic;
SIGNAL \U4|LessThan0~1_combout\ : std_logic;
SIGNAL \U4|Selector3~0_combout\ : std_logic;
SIGNAL \U4|Selector3~1_combout\ : std_logic;
SIGNAL \U4|Selector1~0_combout\ : std_logic;
SIGNAL \U4|Selector1~1_combout\ : std_logic;
SIGNAL \U4|estado_atual.ALIMENTAR~q\ : std_logic;
SIGNAL \U4|Selector3~2_combout\ : std_logic;
SIGNAL \U4|Selector3~3_combout\ : std_logic;
SIGNAL \U4|cont_seg[3]~11_combout\ : std_logic;
SIGNAL \U4|cont_seg[3]~10_combout\ : std_logic;
SIGNAL \U4|cont_seg[3]~12_combout\ : std_logic;
SIGNAL \U4|cont_seg[0]~7\ : std_logic;
SIGNAL \U4|cont_seg[1]~8_combout\ : std_logic;
SIGNAL \U4|LessThan0~0_combout\ : std_logic;
SIGNAL \U4|LessThan1~0_combout\ : std_logic;
SIGNAL \U4|Selector3~6_combout\ : std_logic;
SIGNAL \U4|Selector3~7_combout\ : std_logic;
SIGNAL \U4|estado_atual.BLOQUEIO~q\ : std_logic;
SIGNAL \U4|Selector3~4_combout\ : std_logic;
SIGNAL \U4|Selector3~5_combout\ : std_logic;
SIGNAL \U4|Selector2~0_combout\ : std_logic;
SIGNAL \U4|estado_atual.HIDRATAR~q\ : std_logic;
SIGNAL \U4|led_atuadores~combout\ : std_logic;
SIGNAL \D1|Mux6~0_combout\ : std_logic;
SIGNAL \D1|Mux5~0_combout\ : std_logic;
SIGNAL \D1|Mux4~0_combout\ : std_logic;
SIGNAL \D1|Mux3~0_combout\ : std_logic;
SIGNAL \D1|Mux2~0_combout\ : std_logic;
SIGNAL \D1|Mux1~0_combout\ : std_logic;
SIGNAL \D1|Mux0~0_combout\ : std_logic;
SIGNAL \D2|Mux6~0_combout\ : std_logic;
SIGNAL \D2|Mux5~0_combout\ : std_logic;
SIGNAL \D2|Mux4~0_combout\ : std_logic;
SIGNAL \D2|Mux3~0_combout\ : std_logic;
SIGNAL \D2|Mux2~0_combout\ : std_logic;
SIGNAL \D2|Mux1~0_combout\ : std_logic;
SIGNAL \D2|Mux0~0_combout\ : std_logic;
SIGNAL \D3|Mux6~0_combout\ : std_logic;
SIGNAL \D3|Mux5~0_combout\ : std_logic;
SIGNAL \D3|Mux4~0_combout\ : std_logic;
SIGNAL \D3|Mux3~0_combout\ : std_logic;
SIGNAL \D3|Mux2~0_combout\ : std_logic;
SIGNAL \D3|Mux1~0_combout\ : std_logic;
SIGNAL \D3|Mux0~0_combout\ : std_logic;
SIGNAL \D4|Mux6~0_combout\ : std_logic;
SIGNAL \D4|Mux5~0_combout\ : std_logic;
SIGNAL \D4|Mux4~0_combout\ : std_logic;
SIGNAL \D4|Mux3~0_combout\ : std_logic;
SIGNAL \D4|Mux2~0_combout\ : std_logic;
SIGNAL \D4|Mux1~0_combout\ : std_logic;
SIGNAL \D4|Mux0~0_combout\ : std_logic;
SIGNAL \SW[17]~input_o\ : std_logic;
SIGNAL \alarme_visor[12]~1_combout\ : std_logic;
SIGNAL \alarme_visor[15]~0_combout\ : std_logic;
SIGNAL \alarme_visor[13]~2_combout\ : std_logic;
SIGNAL \D5|Mux6~0_combout\ : std_logic;
SIGNAL \D5|Mux4~0_combout\ : std_logic;
SIGNAL \D5|Mux1~0_combout\ : std_logic;
SIGNAL \D5|Mux1~1_combout\ : std_logic;
SIGNAL \D5|Mux0~4_combout\ : std_logic;
SIGNAL \alarme_visor[11]~6_combout\ : std_logic;
SIGNAL \alarme_visor[10]~5_combout\ : std_logic;
SIGNAL \alarme_visor[8]~3_combout\ : std_logic;
SIGNAL \alarme_visor[9]~4_combout\ : std_logic;
SIGNAL \D6|Mux6~0_combout\ : std_logic;
SIGNAL \D6|Mux5~0_combout\ : std_logic;
SIGNAL \D6|Mux4~0_combout\ : std_logic;
SIGNAL \D6|Mux3~0_combout\ : std_logic;
SIGNAL \D6|Mux2~0_combout\ : std_logic;
SIGNAL \D6|Mux1~0_combout\ : std_logic;
SIGNAL \D6|Mux0~0_combout\ : std_logic;
SIGNAL \alarme_visor[4]~7_combout\ : std_logic;
SIGNAL \alarme_visor[5]~8_combout\ : std_logic;
SIGNAL \alarme_visor[6]~9_combout\ : std_logic;
SIGNAL \D7|Mux6~0_combout\ : std_logic;
SIGNAL \D7|Mux5~0_combout\ : std_logic;
SIGNAL \D7|Mux4~0_combout\ : std_logic;
SIGNAL \D7|Mux3~0_combout\ : std_logic;
SIGNAL \D7|Mux2~0_combout\ : std_logic;
SIGNAL \D7|Mux1~0_combout\ : std_logic;
SIGNAL \D7|Mux0~0_combout\ : std_logic;
SIGNAL \alarme_visor[3]~13_combout\ : std_logic;
SIGNAL \alarme_visor[1]~11_combout\ : std_logic;
SIGNAL \alarme_visor[0]~10_combout\ : std_logic;
SIGNAL \alarme_visor[2]~12_combout\ : std_logic;
SIGNAL \D8|Mux6~0_combout\ : std_logic;
SIGNAL \D8|Mux5~0_combout\ : std_logic;
SIGNAL \D8|Mux4~0_combout\ : std_logic;
SIGNAL \D8|Mux3~0_combout\ : std_logic;
SIGNAL \D8|Mux2~0_combout\ : std_logic;
SIGNAL \D8|Mux1~0_combout\ : std_logic;
SIGNAL \D8|Mux0~0_combout\ : std_logic;
SIGNAL \U2|s_h_dez\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U2|s_m_dez\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U2|s_m_uni\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U4|cont_seg\ : std_logic_vector(5 DOWNTO 0);
SIGNAL reg_al1 : std_logic_vector(15 DOWNTO 0);
SIGNAL \U2|s_segundos\ : std_logic_vector(5 DOWNTO 0);
SIGNAL \U3|contador\ : std_logic_vector(19 DOWNTO 0);
SIGNAL \U2|s_h_uni\ : std_logic_vector(3 DOWNTO 0);
SIGNAL reg_al2 : std_logic_vector(15 DOWNTO 0);
SIGNAL \U1|contador\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \ALT_INV_KEY[3]~input_o\ : std_logic;
SIGNAL \ALT_INV_KEY[2]~input_o\ : std_logic;
SIGNAL \D5|ALT_INV_Mux0~4_combout\ : std_logic;
SIGNAL \D8|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \D7|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \D6|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \D5|ALT_INV_Mux1~1_combout\ : std_logic;
SIGNAL \D5|ALT_INV_Mux1~0_combout\ : std_logic;
SIGNAL \D4|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \D3|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \D2|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \D1|ALT_INV_Mux0~0_combout\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_CLOCK_50 <= CLOCK_50;
ww_KEY <= KEY;
ww_SW <= SW;
LEDR <= ww_LEDR;
LEDG <= ww_LEDG;
HEX7 <= ww_HEX7;
HEX6 <= ww_HEX6;
HEX5 <= ww_HEX5;
HEX4 <= ww_HEX4;
HEX3 <= ww_HEX3;
HEX2 <= ww_HEX2;
HEX1 <= ww_HEX1;
HEX0 <= ww_HEX0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\CLOCK_50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLOCK_50~input_o\);
\ALT_INV_KEY[3]~input_o\ <= NOT \KEY[3]~input_o\;
\ALT_INV_KEY[2]~input_o\ <= NOT \KEY[2]~input_o\;
\D5|ALT_INV_Mux0~4_combout\ <= NOT \D5|Mux0~4_combout\;
\D8|ALT_INV_Mux0~0_combout\ <= NOT \D8|Mux0~0_combout\;
\D7|ALT_INV_Mux0~0_combout\ <= NOT \D7|Mux0~0_combout\;
\D6|ALT_INV_Mux0~0_combout\ <= NOT \D6|Mux0~0_combout\;
\D5|ALT_INV_Mux1~1_combout\ <= NOT \D5|Mux1~1_combout\;
\D5|ALT_INV_Mux1~0_combout\ <= NOT \D5|Mux1~0_combout\;
\D4|ALT_INV_Mux0~0_combout\ <= NOT \D4|Mux0~0_combout\;
\D3|ALT_INV_Mux0~0_combout\ <= NOT \D3|Mux0~0_combout\;
\D2|ALT_INV_Mux0~0_combout\ <= NOT \D2|Mux0~0_combout\;
\D1|ALT_INV_Mux0~0_combout\ <= NOT \D1|Mux0~0_combout\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: IOOBUF_X69_Y73_N16
\LEDR[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \KEY[0]~input_o\,
	devoe => ww_devoe,
	o => \LEDR[0]~output_o\);

-- Location: IOOBUF_X94_Y73_N2
\LEDR[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U4|led_atuadores~combout\,
	devoe => ww_devoe,
	o => \LEDR[1]~output_o\);

-- Location: IOOBUF_X107_Y73_N9
\LEDG[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U4|estado_atual.ALIMENTAR~q\,
	devoe => ww_devoe,
	o => \LEDG[0]~output_o\);

-- Location: IOOBUF_X111_Y73_N9
\LEDG[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U4|estado_atual.HIDRATAR~q\,
	devoe => ww_devoe,
	o => \LEDG[1]~output_o\);

-- Location: IOOBUF_X83_Y73_N2
\LEDG[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[2]~output_o\);

-- Location: IOOBUF_X85_Y73_N23
\LEDG[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[3]~output_o\);

-- Location: IOOBUF_X72_Y73_N16
\LEDG[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[4]~output_o\);

-- Location: IOOBUF_X74_Y73_N16
\LEDG[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[5]~output_o\);

-- Location: IOOBUF_X72_Y73_N23
\LEDG[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[6]~output_o\);

-- Location: IOOBUF_X74_Y73_N23
\LEDG[7]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[7]~output_o\);

-- Location: IOOBUF_X67_Y73_N16
\LEDG[8]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \LEDG[8]~output_o\);

-- Location: IOOBUF_X74_Y0_N16
\HEX7[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[0]~output_o\);

-- Location: IOOBUF_X67_Y0_N9
\HEX7[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[1]~output_o\);

-- Location: IOOBUF_X62_Y0_N23
\HEX7[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[2]~output_o\);

-- Location: IOOBUF_X62_Y0_N16
\HEX7[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[3]~output_o\);

-- Location: IOOBUF_X67_Y0_N2
\HEX7[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[4]~output_o\);

-- Location: IOOBUF_X69_Y0_N9
\HEX7[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[5]~output_o\);

-- Location: IOOBUF_X54_Y0_N23
\HEX7[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D1|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX7[6]~output_o\);

-- Location: IOOBUF_X89_Y0_N23
\HEX6[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[0]~output_o\);

-- Location: IOOBUF_X65_Y0_N2
\HEX6[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[1]~output_o\);

-- Location: IOOBUF_X65_Y0_N9
\HEX6[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[2]~output_o\);

-- Location: IOOBUF_X89_Y0_N16
\HEX6[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[3]~output_o\);

-- Location: IOOBUF_X67_Y0_N16
\HEX6[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[4]~output_o\);

-- Location: IOOBUF_X67_Y0_N23
\HEX6[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[5]~output_o\);

-- Location: IOOBUF_X74_Y0_N23
\HEX6[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D2|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX6[6]~output_o\);

-- Location: IOOBUF_X85_Y0_N9
\HEX5[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[0]~output_o\);

-- Location: IOOBUF_X87_Y0_N16
\HEX5[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[1]~output_o\);

-- Location: IOOBUF_X98_Y0_N16
\HEX5[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[2]~output_o\);

-- Location: IOOBUF_X72_Y0_N2
\HEX5[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[3]~output_o\);

-- Location: IOOBUF_X72_Y0_N9
\HEX5[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[4]~output_o\);

-- Location: IOOBUF_X79_Y0_N16
\HEX5[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[5]~output_o\);

-- Location: IOOBUF_X69_Y0_N2
\HEX5[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D3|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX5[6]~output_o\);

-- Location: IOOBUF_X98_Y0_N23
\HEX4[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[0]~output_o\);

-- Location: IOOBUF_X107_Y0_N9
\HEX4[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[1]~output_o\);

-- Location: IOOBUF_X74_Y0_N9
\HEX4[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[2]~output_o\);

-- Location: IOOBUF_X74_Y0_N2
\HEX4[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[3]~output_o\);

-- Location: IOOBUF_X83_Y0_N23
\HEX4[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[4]~output_o\);

-- Location: IOOBUF_X83_Y0_N16
\HEX4[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[5]~output_o\);

-- Location: IOOBUF_X79_Y0_N23
\HEX4[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D4|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX4[6]~output_o\);

-- Location: IOOBUF_X115_Y25_N16
\HEX3[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D5|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[0]~output_o\);

-- Location: IOOBUF_X115_Y29_N2
\HEX3[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \alarme_visor[15]~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[1]~output_o\);

-- Location: IOOBUF_X100_Y0_N2
\HEX3[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D5|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[2]~output_o\);

-- Location: IOOBUF_X111_Y0_N2
\HEX3[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D5|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[3]~output_o\);

-- Location: IOOBUF_X105_Y0_N23
\HEX3[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D5|ALT_INV_Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[4]~output_o\);

-- Location: IOOBUF_X105_Y0_N9
\HEX3[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D5|ALT_INV_Mux1~1_combout\,
	devoe => ww_devoe,
	o => \HEX3[5]~output_o\);

-- Location: IOOBUF_X105_Y0_N2
\HEX3[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D5|ALT_INV_Mux0~4_combout\,
	devoe => ww_devoe,
	o => \HEX3[6]~output_o\);

-- Location: IOOBUF_X115_Y17_N9
\HEX2[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X115_Y16_N2
\HEX2[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X115_Y19_N9
\HEX2[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X115_Y19_N2
\HEX2[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X115_Y18_N2
\HEX2[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X115_Y20_N2
\HEX2[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X115_Y21_N16
\HEX2[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D6|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOOBUF_X115_Y41_N2
\HEX1[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[0]~output_o\);

-- Location: IOOBUF_X115_Y30_N9
\HEX1[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[1]~output_o\);

-- Location: IOOBUF_X115_Y25_N23
\HEX1[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[2]~output_o\);

-- Location: IOOBUF_X115_Y30_N2
\HEX1[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[3]~output_o\);

-- Location: IOOBUF_X115_Y20_N9
\HEX1[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[4]~output_o\);

-- Location: IOOBUF_X115_Y22_N2
\HEX1[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[5]~output_o\);

-- Location: IOOBUF_X115_Y28_N9
\HEX1[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D7|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[6]~output_o\);

-- Location: IOOBUF_X69_Y73_N23
\HEX0[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X107_Y73_N23
\HEX0[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X67_Y73_N23
\HEX0[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X115_Y50_N2
\HEX0[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOOBUF_X115_Y54_N16
\HEX0[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[4]~output_o\);

-- Location: IOOBUF_X115_Y67_N16
\HEX0[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[5]~output_o\);

-- Location: IOOBUF_X115_Y69_N2
\HEX0[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \D8|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[6]~output_o\);

-- Location: IOIBUF_X115_Y40_N8
\KEY[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(0),
	o => \KEY[0]~input_o\);

-- Location: IOIBUF_X0_Y36_N15
\CLOCK_50~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK_50,
	o => \CLOCK_50~input_o\);

-- Location: CLKCTRL_G4
\CLOCK_50~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK_50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLOCK_50~inputclkctrl_outclk\);

-- Location: LCCOMB_X106_Y20_N6
\U1|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~0_combout\ = \U1|contador\(0) $ (VCC)
-- \U1|Add0~1\ = CARRY(\U1|contador\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(0),
	datad => VCC,
	combout => \U1|Add0~0_combout\,
	cout => \U1|Add0~1\);

-- Location: FF_X106_Y20_N7
\U1|contador[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(0));

-- Location: LCCOMB_X106_Y20_N8
\U1|Add0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~2_combout\ = (\U1|contador\(1) & (!\U1|Add0~1\)) # (!\U1|contador\(1) & ((\U1|Add0~1\) # (GND)))
-- \U1|Add0~3\ = CARRY((!\U1|Add0~1\) # (!\U1|contador\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(1),
	datad => VCC,
	cin => \U1|Add0~1\,
	combout => \U1|Add0~2_combout\,
	cout => \U1|Add0~3\);

-- Location: FF_X106_Y20_N9
\U1|contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(1));

-- Location: LCCOMB_X106_Y20_N10
\U1|Add0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~4_combout\ = (\U1|contador\(2) & (\U1|Add0~3\ $ (GND))) # (!\U1|contador\(2) & (!\U1|Add0~3\ & VCC))
-- \U1|Add0~5\ = CARRY((\U1|contador\(2) & !\U1|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(2),
	datad => VCC,
	cin => \U1|Add0~3\,
	combout => \U1|Add0~4_combout\,
	cout => \U1|Add0~5\);

-- Location: FF_X106_Y20_N11
\U1|contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~4_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(2));

-- Location: LCCOMB_X106_Y20_N12
\U1|Add0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~6_combout\ = (\U1|contador\(3) & (!\U1|Add0~5\)) # (!\U1|contador\(3) & ((\U1|Add0~5\) # (GND)))
-- \U1|Add0~7\ = CARRY((!\U1|Add0~5\) # (!\U1|contador\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(3),
	datad => VCC,
	cin => \U1|Add0~5\,
	combout => \U1|Add0~6_combout\,
	cout => \U1|Add0~7\);

-- Location: FF_X106_Y20_N13
\U1|contador[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(3));

-- Location: LCCOMB_X106_Y20_N14
\U1|Add0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~8_combout\ = (\U1|contador\(4) & (\U1|Add0~7\ $ (GND))) # (!\U1|contador\(4) & (!\U1|Add0~7\ & VCC))
-- \U1|Add0~9\ = CARRY((\U1|contador\(4) & !\U1|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(4),
	datad => VCC,
	cin => \U1|Add0~7\,
	combout => \U1|Add0~8_combout\,
	cout => \U1|Add0~9\);

-- Location: FF_X106_Y20_N15
\U1|contador[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(4));

-- Location: LCCOMB_X106_Y20_N16
\U1|Add0~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~10_combout\ = (\U1|contador\(5) & (!\U1|Add0~9\)) # (!\U1|contador\(5) & ((\U1|Add0~9\) # (GND)))
-- \U1|Add0~11\ = CARRY((!\U1|Add0~9\) # (!\U1|contador\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(5),
	datad => VCC,
	cin => \U1|Add0~9\,
	combout => \U1|Add0~10_combout\,
	cout => \U1|Add0~11\);

-- Location: FF_X106_Y20_N17
\U1|contador[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~10_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(5));

-- Location: LCCOMB_X106_Y20_N2
\U1|Equal0~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~6_combout\ = (\U1|contador\(3) & (\U1|contador\(2) & (\U1|contador\(4) & \U1|contador\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(3),
	datab => \U1|contador\(2),
	datac => \U1|contador\(4),
	datad => \U1|contador\(5),
	combout => \U1|Equal0~6_combout\);

-- Location: LCCOMB_X106_Y20_N18
\U1|Add0~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~12_combout\ = (\U1|contador\(6) & (\U1|Add0~11\ $ (GND))) # (!\U1|contador\(6) & (!\U1|Add0~11\ & VCC))
-- \U1|Add0~13\ = CARRY((\U1|contador\(6) & !\U1|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(6),
	datad => VCC,
	cin => \U1|Add0~11\,
	combout => \U1|Add0~12_combout\,
	cout => \U1|Add0~13\);

-- Location: FF_X106_Y20_N19
\U1|contador[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~12_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(6));

-- Location: LCCOMB_X106_Y20_N20
\U1|Add0~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~14_combout\ = (\U1|contador\(7) & (!\U1|Add0~13\)) # (!\U1|contador\(7) & ((\U1|Add0~13\) # (GND)))
-- \U1|Add0~15\ = CARRY((!\U1|Add0~13\) # (!\U1|contador\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(7),
	datad => VCC,
	cin => \U1|Add0~13\,
	combout => \U1|Add0~14_combout\,
	cout => \U1|Add0~15\);

-- Location: LCCOMB_X106_Y20_N0
\U1|prox_contador[7]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[7]~11_combout\ = (\U1|Add0~14_combout\ & !\U1|Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|Add0~14_combout\,
	datad => \U1|Equal0~8_combout\,
	combout => \U1|prox_contador[7]~11_combout\);

-- Location: FF_X106_Y20_N1
\U1|contador[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[7]~11_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(7));

-- Location: LCCOMB_X106_Y20_N22
\U1|Add0~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~16_combout\ = (\U1|contador\(8) & (\U1|Add0~15\ $ (GND))) # (!\U1|contador\(8) & (!\U1|Add0~15\ & VCC))
-- \U1|Add0~17\ = CARRY((\U1|contador\(8) & !\U1|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(8),
	datad => VCC,
	cin => \U1|Add0~15\,
	combout => \U1|Add0~16_combout\,
	cout => \U1|Add0~17\);

-- Location: FF_X106_Y20_N23
\U1|contador[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~16_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(8));

-- Location: LCCOMB_X106_Y20_N24
\U1|Add0~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~18_combout\ = (\U1|contador\(9) & (!\U1|Add0~17\)) # (!\U1|contador\(9) & ((\U1|Add0~17\) # (GND)))
-- \U1|Add0~19\ = CARRY((!\U1|Add0~17\) # (!\U1|contador\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(9),
	datad => VCC,
	cin => \U1|Add0~17\,
	combout => \U1|Add0~18_combout\,
	cout => \U1|Add0~19\);

-- Location: FF_X106_Y20_N25
\U1|contador[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~18_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(9));

-- Location: LCCOMB_X107_Y20_N8
\U1|Equal0~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~5_combout\ = (!\U1|contador\(7) & (!\U1|contador\(9) & (!\U1|contador\(8) & \U1|contador\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(7),
	datab => \U1|contador\(9),
	datac => \U1|contador\(8),
	datad => \U1|contador\(6),
	combout => \U1|Equal0~5_combout\);

-- Location: LCCOMB_X106_Y20_N4
\U1|Equal0~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~7_combout\ = (\U1|contador\(0) & \U1|contador\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|contador\(0),
	datad => \U1|contador\(1),
	combout => \U1|Equal0~7_combout\);

-- Location: LCCOMB_X106_Y20_N26
\U1|Add0~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~20_combout\ = (\U1|contador\(10) & (\U1|Add0~19\ $ (GND))) # (!\U1|contador\(10) & (!\U1|Add0~19\ & VCC))
-- \U1|Add0~21\ = CARRY((\U1|contador\(10) & !\U1|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(10),
	datad => VCC,
	cin => \U1|Add0~19\,
	combout => \U1|Add0~20_combout\,
	cout => \U1|Add0~21\);

-- Location: FF_X106_Y20_N27
\U1|contador[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~20_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(10));

-- Location: LCCOMB_X106_Y20_N28
\U1|Add0~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~22_combout\ = (\U1|contador\(11) & (!\U1|Add0~21\)) # (!\U1|contador\(11) & ((\U1|Add0~21\) # (GND)))
-- \U1|Add0~23\ = CARRY((!\U1|Add0~21\) # (!\U1|contador\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(11),
	datad => VCC,
	cin => \U1|Add0~21\,
	combout => \U1|Add0~22_combout\,
	cout => \U1|Add0~23\);

-- Location: FF_X106_Y20_N29
\U1|contador[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~22_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(11));

-- Location: LCCOMB_X106_Y20_N30
\U1|Add0~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~24_combout\ = (\U1|contador\(12) & (\U1|Add0~23\ $ (GND))) # (!\U1|contador\(12) & (!\U1|Add0~23\ & VCC))
-- \U1|Add0~25\ = CARRY((\U1|contador\(12) & !\U1|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(12),
	datad => VCC,
	cin => \U1|Add0~23\,
	combout => \U1|Add0~24_combout\,
	cout => \U1|Add0~25\);

-- Location: LCCOMB_X107_Y19_N0
\U1|prox_contador[12]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[12]~10_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|Equal0~8_combout\,
	datac => \U1|Add0~24_combout\,
	combout => \U1|prox_contador[12]~10_combout\);

-- Location: FF_X107_Y19_N1
\U1|contador[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[12]~10_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(12));

-- Location: LCCOMB_X106_Y19_N0
\U1|Add0~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~26_combout\ = (\U1|contador\(13) & (!\U1|Add0~25\)) # (!\U1|contador\(13) & ((\U1|Add0~25\) # (GND)))
-- \U1|Add0~27\ = CARRY((!\U1|Add0~25\) # (!\U1|contador\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(13),
	datad => VCC,
	cin => \U1|Add0~25\,
	combout => \U1|Add0~26_combout\,
	cout => \U1|Add0~27\);

-- Location: LCCOMB_X107_Y19_N30
\U1|prox_contador[13]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[13]~9_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|Equal0~8_combout\,
	datac => \U1|Add0~26_combout\,
	combout => \U1|prox_contador[13]~9_combout\);

-- Location: FF_X107_Y19_N31
\U1|contador[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[13]~9_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(13));

-- Location: LCCOMB_X106_Y19_N2
\U1|Add0~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~28_combout\ = (\U1|contador\(14) & (\U1|Add0~27\ $ (GND))) # (!\U1|contador\(14) & (!\U1|Add0~27\ & VCC))
-- \U1|Add0~29\ = CARRY((\U1|contador\(14) & !\U1|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(14),
	datad => VCC,
	cin => \U1|Add0~27\,
	combout => \U1|Add0~28_combout\,
	cout => \U1|Add0~29\);

-- Location: LCCOMB_X107_Y19_N26
\U1|prox_contador[14]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[14]~8_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~28_combout\,
	combout => \U1|prox_contador[14]~8_combout\);

-- Location: FF_X107_Y19_N27
\U1|contador[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[14]~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(14));

-- Location: LCCOMB_X106_Y19_N4
\U1|Add0~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~30_combout\ = (\U1|contador\(15) & (!\U1|Add0~29\)) # (!\U1|contador\(15) & ((\U1|Add0~29\) # (GND)))
-- \U1|Add0~31\ = CARRY((!\U1|Add0~29\) # (!\U1|contador\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(15),
	datad => VCC,
	cin => \U1|Add0~29\,
	combout => \U1|Add0~30_combout\,
	cout => \U1|Add0~31\);

-- Location: LCCOMB_X107_Y19_N20
\U1|prox_contador[15]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[15]~7_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|Equal0~8_combout\,
	datad => \U1|Add0~30_combout\,
	combout => \U1|prox_contador[15]~7_combout\);

-- Location: FF_X107_Y19_N21
\U1|contador[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[15]~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(15));

-- Location: LCCOMB_X106_Y19_N6
\U1|Add0~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~32_combout\ = (\U1|contador\(16) & (\U1|Add0~31\ $ (GND))) # (!\U1|contador\(16) & (!\U1|Add0~31\ & VCC))
-- \U1|Add0~33\ = CARRY((\U1|contador\(16) & !\U1|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(16),
	datad => VCC,
	cin => \U1|Add0~31\,
	combout => \U1|Add0~32_combout\,
	cout => \U1|Add0~33\);

-- Location: FF_X106_Y19_N7
\U1|contador[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~32_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(16));

-- Location: LCCOMB_X106_Y19_N8
\U1|Add0~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~34_combout\ = (\U1|contador\(17) & (!\U1|Add0~33\)) # (!\U1|contador\(17) & ((\U1|Add0~33\) # (GND)))
-- \U1|Add0~35\ = CARRY((!\U1|Add0~33\) # (!\U1|contador\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(17),
	datad => VCC,
	cin => \U1|Add0~33\,
	combout => \U1|Add0~34_combout\,
	cout => \U1|Add0~35\);

-- Location: LCCOMB_X107_Y19_N22
\U1|prox_contador[17]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[17]~6_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~34_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~34_combout\,
	combout => \U1|prox_contador[17]~6_combout\);

-- Location: FF_X107_Y19_N23
\U1|contador[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[17]~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(17));

-- Location: LCCOMB_X107_Y19_N12
\U1|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~2_combout\ = (\U1|contador\(17) & (!\U1|contador\(16) & (\U1|contador\(14) & \U1|contador\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(17),
	datab => \U1|contador\(16),
	datac => \U1|contador\(14),
	datad => \U1|contador\(15),
	combout => \U1|Equal0~2_combout\);

-- Location: LCCOMB_X106_Y19_N10
\U1|Add0~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~36_combout\ = (\U1|contador\(18) & (\U1|Add0~35\ $ (GND))) # (!\U1|contador\(18) & (!\U1|Add0~35\ & VCC))
-- \U1|Add0~37\ = CARRY((\U1|contador\(18) & !\U1|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(18),
	datad => VCC,
	cin => \U1|Add0~35\,
	combout => \U1|Add0~36_combout\,
	cout => \U1|Add0~37\);

-- Location: FF_X106_Y19_N11
\U1|contador[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~36_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(18));

-- Location: LCCOMB_X106_Y19_N12
\U1|Add0~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~38_combout\ = (\U1|contador\(19) & (!\U1|Add0~37\)) # (!\U1|contador\(19) & ((\U1|Add0~37\) # (GND)))
-- \U1|Add0~39\ = CARRY((!\U1|Add0~37\) # (!\U1|contador\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(19),
	datad => VCC,
	cin => \U1|Add0~37\,
	combout => \U1|Add0~38_combout\,
	cout => \U1|Add0~39\);

-- Location: LCCOMB_X107_Y19_N6
\U1|prox_contador[19]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[19]~5_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~38_combout\,
	combout => \U1|prox_contador[19]~5_combout\);

-- Location: FF_X107_Y19_N7
\U1|contador[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[19]~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(19));

-- Location: LCCOMB_X106_Y19_N14
\U1|Add0~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~40_combout\ = (\U1|contador\(20) & (\U1|Add0~39\ $ (GND))) # (!\U1|contador\(20) & (!\U1|Add0~39\ & VCC))
-- \U1|Add0~41\ = CARRY((\U1|contador\(20) & !\U1|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(20),
	datad => VCC,
	cin => \U1|Add0~39\,
	combout => \U1|Add0~40_combout\,
	cout => \U1|Add0~41\);

-- Location: LCCOMB_X106_Y19_N30
\U1|prox_contador[20]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[20]~4_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U1|Equal0~8_combout\,
	datac => \U1|Add0~40_combout\,
	combout => \U1|prox_contador[20]~4_combout\);

-- Location: FF_X106_Y19_N31
\U1|contador[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[20]~4_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(20));

-- Location: LCCOMB_X106_Y19_N16
\U1|Add0~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~42_combout\ = (\U1|contador\(21) & (!\U1|Add0~41\)) # (!\U1|contador\(21) & ((\U1|Add0~41\) # (GND)))
-- \U1|Add0~43\ = CARRY((!\U1|Add0~41\) # (!\U1|contador\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(21),
	datad => VCC,
	cin => \U1|Add0~41\,
	combout => \U1|Add0~42_combout\,
	cout => \U1|Add0~43\);

-- Location: LCCOMB_X106_Y19_N28
\U1|prox_contador[21]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[21]~3_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~42_combout\,
	combout => \U1|prox_contador[21]~3_combout\);

-- Location: FF_X106_Y19_N29
\U1|contador[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[21]~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(21));

-- Location: LCCOMB_X107_Y19_N28
\U1|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~1_combout\ = (\U1|contador\(19) & (\U1|contador\(20) & (\U1|contador\(21) & !\U1|contador\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(19),
	datab => \U1|contador\(20),
	datac => \U1|contador\(21),
	datad => \U1|contador\(18),
	combout => \U1|Equal0~1_combout\);

-- Location: LCCOMB_X106_Y19_N18
\U1|Add0~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~44_combout\ = (\U1|contador\(22) & (\U1|Add0~43\ $ (GND))) # (!\U1|contador\(22) & (!\U1|Add0~43\ & VCC))
-- \U1|Add0~45\ = CARRY((\U1|contador\(22) & !\U1|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U1|contador\(22),
	datad => VCC,
	cin => \U1|Add0~43\,
	combout => \U1|Add0~44_combout\,
	cout => \U1|Add0~45\);

-- Location: LCCOMB_X107_Y19_N10
\U1|prox_contador[22]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[22]~2_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~44_combout\,
	combout => \U1|prox_contador[22]~2_combout\);

-- Location: FF_X107_Y19_N11
\U1|contador[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[22]~2_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(22));

-- Location: LCCOMB_X106_Y19_N20
\U1|Add0~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~46_combout\ = (\U1|contador\(23) & (!\U1|Add0~45\)) # (!\U1|contador\(23) & ((\U1|Add0~45\) # (GND)))
-- \U1|Add0~47\ = CARRY((!\U1|Add0~45\) # (!\U1|contador\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(23),
	datad => VCC,
	cin => \U1|Add0~45\,
	combout => \U1|Add0~46_combout\,
	cout => \U1|Add0~47\);

-- Location: LCCOMB_X107_Y19_N4
\U1|prox_contador[23]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[23]~1_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~46_combout\,
	combout => \U1|prox_contador[23]~1_combout\);

-- Location: FF_X107_Y19_N5
\U1|contador[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[23]~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(23));

-- Location: LCCOMB_X106_Y19_N22
\U1|Add0~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~48_combout\ = (\U1|contador\(24) & (\U1|Add0~47\ $ (GND))) # (!\U1|contador\(24) & (!\U1|Add0~47\ & VCC))
-- \U1|Add0~49\ = CARRY((\U1|contador\(24) & !\U1|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(24),
	datad => VCC,
	cin => \U1|Add0~47\,
	combout => \U1|Add0~48_combout\,
	cout => \U1|Add0~49\);

-- Location: FF_X106_Y19_N23
\U1|contador[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|Add0~48_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(24));

-- Location: LCCOMB_X106_Y19_N24
\U1|Add0~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Add0~50_combout\ = \U1|contador\(25) $ (\U1|Add0~49\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(25),
	cin => \U1|Add0~49\,
	combout => \U1|Add0~50_combout\);

-- Location: LCCOMB_X106_Y19_N26
\U1|prox_contador[25]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|prox_contador[25]~0_combout\ = (!\U1|Equal0~8_combout\ & \U1|Add0~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U1|Equal0~8_combout\,
	datad => \U1|Add0~50_combout\,
	combout => \U1|prox_contador[25]~0_combout\);

-- Location: FF_X106_Y19_N27
\U1|contador[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U1|prox_contador[25]~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|contador\(25));

-- Location: LCCOMB_X107_Y19_N8
\U1|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~0_combout\ = (!\U1|contador\(24) & (\U1|contador\(23) & (\U1|contador\(25) & \U1|contador\(22))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(24),
	datab => \U1|contador\(23),
	datac => \U1|contador\(25),
	datad => \U1|contador\(22),
	combout => \U1|Equal0~0_combout\);

-- Location: LCCOMB_X107_Y19_N18
\U1|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~3_combout\ = (\U1|contador\(13) & (\U1|contador\(12) & (!\U1|contador\(11) & !\U1|contador\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|contador\(13),
	datab => \U1|contador\(12),
	datac => \U1|contador\(11),
	datad => \U1|contador\(10),
	combout => \U1|Equal0~3_combout\);

-- Location: LCCOMB_X107_Y19_N16
\U1|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~4_combout\ = (\U1|Equal0~2_combout\ & (\U1|Equal0~1_combout\ & (\U1|Equal0~0_combout\ & \U1|Equal0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|Equal0~2_combout\,
	datab => \U1|Equal0~1_combout\,
	datac => \U1|Equal0~0_combout\,
	datad => \U1|Equal0~3_combout\,
	combout => \U1|Equal0~4_combout\);

-- Location: LCCOMB_X107_Y19_N14
\U1|Equal0~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U1|Equal0~8_combout\ = (\U1|Equal0~6_combout\ & (\U1|Equal0~5_combout\ & (\U1|Equal0~7_combout\ & \U1|Equal0~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|Equal0~6_combout\,
	datab => \U1|Equal0~5_combout\,
	datac => \U1|Equal0~7_combout\,
	datad => \U1|Equal0~4_combout\,
	combout => \U1|Equal0~8_combout\);

-- Location: FF_X108_Y17_N27
\U1|tick_1sec\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U1|Equal0~8_combout\,
	clrn => \KEY[0]~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U1|tick_1sec~q\);

-- Location: LCCOMB_X110_Y18_N10
\U4|cont_seg[0]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[0]~6_combout\ = (\U4|cont_seg\(0) & (\U1|tick_1sec~q\ $ (VCC))) # (!\U4|cont_seg\(0) & (\U1|tick_1sec~q\ & VCC))
-- \U4|cont_seg[0]~7\ = CARRY((\U4|cont_seg\(0) & \U1|tick_1sec~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|cont_seg\(0),
	datab => \U1|tick_1sec~q\,
	datad => VCC,
	combout => \U4|cont_seg[0]~6_combout\,
	cout => \U4|cont_seg[0]~7\);

-- Location: IOIBUF_X115_Y7_N15
\SW[12]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(12),
	o => \SW[12]~input_o\);

-- Location: IOIBUF_X115_Y16_N8
\SW[9]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(9),
	o => \SW[9]~input_o\);

-- Location: IOIBUF_X115_Y4_N15
\SW[10]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(10),
	o => \SW[10]~input_o\);

-- Location: IOIBUF_X115_Y4_N22
\SW[8]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(8),
	o => \SW[8]~input_o\);

-- Location: LCCOMB_X112_Y17_N30
\sw_formatado[9]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[9]~2_combout\ = (\SW[10]~input_o\ & (!\SW[12]~input_o\)) # (!\SW[10]~input_o\ & (!\SW[8]~input_o\ & ((!\SW[9]~input_o\) # (!\SW[12]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[12]~input_o\,
	datab => \SW[9]~input_o\,
	datac => \SW[10]~input_o\,
	datad => \SW[8]~input_o\,
	combout => \sw_formatado[9]~2_combout\);

-- Location: IOIBUF_X115_Y42_N15
\KEY[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(2),
	o => \KEY[2]~input_o\);

-- Location: FF_X112_Y17_N13
\reg_al1[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[9]~2_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(9));

-- Location: LCCOMB_X112_Y17_N26
\sw_formatado[11]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[11]~0_combout\ = (\SW[12]~input_o\ & (!\SW[9]~input_o\ & (!\SW[10]~input_o\))) # (!\SW[12]~input_o\ & (((!\SW[9]~input_o\ & !\SW[8]~input_o\)) # (!\SW[10]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[12]~input_o\,
	datab => \SW[9]~input_o\,
	datac => \SW[10]~input_o\,
	datad => \SW[8]~input_o\,
	combout => \sw_formatado[11]~0_combout\);

-- Location: IOIBUF_X115_Y15_N1
\SW[7]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

-- Location: LCCOMB_X112_Y17_N24
\sw_formatado[8]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[8]~1_combout\ = (\sw_formatado[11]~0_combout\ & !\SW[7]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sw_formatado[11]~0_combout\,
	datad => \SW[7]~input_o\,
	combout => \sw_formatado[8]~1_combout\);

-- Location: LCCOMB_X112_Y17_N16
\reg_al1[8]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al1[8]~feeder_combout\ = \sw_formatado[8]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \sw_formatado[8]~1_combout\,
	combout => \reg_al1[8]~feeder_combout\);

-- Location: FF_X112_Y17_N17
\reg_al1[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al1[8]~feeder_combout\,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(8));

-- Location: IOIBUF_X115_Y13_N1
\SW[16]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(16),
	o => \SW[16]~input_o\);

-- Location: LCCOMB_X111_Y17_N28
\U2|Add3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add3~0_combout\ = \U2|s_h_uni\(0) $ (\U2|s_h_uni\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_h_uni\(0),
	datad => \U2|s_h_uni\(1),
	combout => \U2|Add3~0_combout\);

-- Location: LCCOMB_X111_Y17_N18
\U2|prox_h_uni[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|prox_h_uni[1]~1_combout\ = (\U2|Add3~0_combout\ & (((\SW[16]~input_o\ & !\sw_formatado[9]~2_combout\)) # (!\U2|s_h_dez[0]~9_combout\))) # (!\U2|Add3~0_combout\ & (\SW[16]~input_o\ & (!\sw_formatado[9]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Add3~0_combout\,
	datab => \SW[16]~input_o\,
	datac => \sw_formatado[9]~2_combout\,
	datad => \U2|s_h_dez[0]~9_combout\,
	combout => \U2|prox_h_uni[1]~1_combout\);

-- Location: IOIBUF_X115_Y10_N1
\SW[6]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: LCCOMB_X107_Y17_N10
\U2|s_segundos[0]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_segundos[0]~6_combout\ = (\U2|s_segundos\(0) & (\U1|tick_1sec~q\ $ (VCC))) # (!\U2|s_segundos\(0) & (\U1|tick_1sec~q\ & VCC))
-- \U2|s_segundos[0]~7\ = CARRY((\U2|s_segundos\(0) & \U1|tick_1sec~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_segundos\(0),
	datab => \U1|tick_1sec~q\,
	datad => VCC,
	combout => \U2|s_segundos[0]~6_combout\,
	cout => \U2|s_segundos[0]~7\);

-- Location: LCCOMB_X107_Y17_N12
\U2|s_segundos[1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_segundos[1]~8_combout\ = (\U2|s_segundos\(1) & (!\U2|s_segundos[0]~7\)) # (!\U2|s_segundos\(1) & ((\U2|s_segundos[0]~7\) # (GND)))
-- \U2|s_segundos[1]~9\ = CARRY((!\U2|s_segundos[0]~7\) # (!\U2|s_segundos\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_segundos\(1),
	datad => VCC,
	cin => \U2|s_segundos[0]~7\,
	combout => \U2|s_segundos[1]~8_combout\,
	cout => \U2|s_segundos[1]~9\);

-- Location: LCCOMB_X107_Y17_N14
\U2|s_segundos[2]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_segundos[2]~10_combout\ = (\U2|s_segundos\(2) & (\U2|s_segundos[1]~9\ $ (GND))) # (!\U2|s_segundos\(2) & (!\U2|s_segundos[1]~9\ & VCC))
-- \U2|s_segundos[2]~11\ = CARRY((\U2|s_segundos\(2) & !\U2|s_segundos[1]~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_segundos\(2),
	datad => VCC,
	cin => \U2|s_segundos[1]~9\,
	combout => \U2|s_segundos[2]~10_combout\,
	cout => \U2|s_segundos[2]~11\);

-- Location: FF_X107_Y17_N15
\U2|s_segundos[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_segundos[2]~10_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U2|s_m_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_segundos\(2));

-- Location: LCCOMB_X107_Y17_N16
\U2|s_segundos[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_segundos[3]~12_combout\ = (\U2|s_segundos\(3) & (!\U2|s_segundos[2]~11\)) # (!\U2|s_segundos\(3) & ((\U2|s_segundos[2]~11\) # (GND)))
-- \U2|s_segundos[3]~13\ = CARRY((!\U2|s_segundos[2]~11\) # (!\U2|s_segundos\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_segundos\(3),
	datad => VCC,
	cin => \U2|s_segundos[2]~11\,
	combout => \U2|s_segundos[3]~12_combout\,
	cout => \U2|s_segundos[3]~13\);

-- Location: FF_X107_Y17_N17
\U2|s_segundos[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_segundos[3]~12_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U2|s_m_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_segundos\(3));

-- Location: LCCOMB_X107_Y17_N18
\U2|s_segundos[4]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_segundos[4]~14_combout\ = (\U2|s_segundos\(4) & (\U2|s_segundos[3]~13\ $ (GND))) # (!\U2|s_segundos\(4) & (!\U2|s_segundos[3]~13\ & VCC))
-- \U2|s_segundos[4]~15\ = CARRY((\U2|s_segundos\(4) & !\U2|s_segundos[3]~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_segundos\(4),
	datad => VCC,
	cin => \U2|s_segundos[3]~13\,
	combout => \U2|s_segundos[4]~14_combout\,
	cout => \U2|s_segundos[4]~15\);

-- Location: FF_X107_Y17_N19
\U2|s_segundos[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_segundos[4]~14_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U2|s_m_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_segundos\(4));

-- Location: LCCOMB_X107_Y17_N20
\U2|s_segundos[5]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_segundos[5]~16_combout\ = \U2|s_segundos[4]~15\ $ (\U2|s_segundos\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U2|s_segundos\(5),
	cin => \U2|s_segundos[4]~15\,
	combout => \U2|s_segundos[5]~16_combout\);

-- Location: FF_X107_Y17_N21
\U2|s_segundos[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_segundos[5]~16_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U2|s_m_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_segundos\(5));

-- Location: LCCOMB_X107_Y17_N2
\U2|tick_1min~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|tick_1min~1_combout\ = ((!\U2|s_segundos\(4)) # (!\U2|s_segundos\(5))) # (!\U2|s_segundos\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_segundos\(3),
	datac => \U2|s_segundos\(5),
	datad => \U2|s_segundos\(4),
	combout => \U2|tick_1min~1_combout\);

-- Location: LCCOMB_X107_Y17_N6
\U2|s_m_uni[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[0]~0_combout\ = (\SW[16]~input_o\) # ((!\U2|tick_1min~0_combout\ & !\U2|tick_1min~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datac => \U2|tick_1min~0_combout\,
	datad => \U2|tick_1min~1_combout\,
	combout => \U2|s_m_uni[0]~0_combout\);

-- Location: FF_X107_Y17_N11
\U2|s_segundos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_segundos[0]~6_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U2|s_m_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_segundos\(0));

-- Location: FF_X107_Y17_N13
\U2|s_segundos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_segundos[1]~8_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U2|s_m_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_segundos\(1));

-- Location: LCCOMB_X107_Y17_N4
\U2|tick_1min~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|tick_1min~0_combout\ = ((\U2|s_segundos\(2)) # ((!\U1|tick_1sec~q\) # (!\U2|s_segundos\(0)))) # (!\U2|s_segundos\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_segundos\(1),
	datab => \U2|s_segundos\(2),
	datac => \U2|s_segundos\(0),
	datad => \U1|tick_1sec~q\,
	combout => \U2|tick_1min~0_combout\);

-- Location: IOIBUF_X115_Y13_N8
\SW[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: IOIBUF_X115_Y15_N8
\SW[2]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: IOIBUF_X115_Y14_N1
\SW[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: IOIBUF_X115_Y17_N1
\SW[0]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: LCCOMB_X112_Y18_N24
\sw_formatado[0]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[0]~7_combout\ = (!\SW[0]~input_o\ & (((!\SW[2]~input_o\ & !\SW[1]~input_o\)) # (!\SW[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[3]~input_o\,
	datab => \SW[2]~input_o\,
	datac => \SW[1]~input_o\,
	datad => \SW[0]~input_o\,
	combout => \sw_formatado[0]~7_combout\);

-- Location: LCCOMB_X111_Y18_N28
\U2|s_m_uni[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[0]~1_combout\ = (\SW[16]~input_o\ & (((\U2|s_m_uni\(0) & !\U2|s_m_uni[0]~0_combout\)) # (!\sw_formatado[0]~7_combout\))) # (!\SW[16]~input_o\ & ((\U2|s_m_uni\(0) $ (\U2|s_m_uni[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \sw_formatado[0]~7_combout\,
	datac => \U2|s_m_uni\(0),
	datad => \U2|s_m_uni[0]~0_combout\,
	combout => \U2|s_m_uni[0]~1_combout\);

-- Location: FF_X111_Y18_N29
\U2|s_m_uni[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_uni[0]~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_uni\(0));

-- Location: LCCOMB_X112_Y18_N22
\sw_formatado[1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[1]~8_combout\ = (\SW[3]~input_o\) # (!\SW[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[1]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \sw_formatado[1]~8_combout\);

-- Location: LCCOMB_X111_Y18_N2
\U2|s_m_uni[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[1]~2_combout\ = (\SW[16]~input_o\ & (((\U2|s_m_uni\(1) & !\U2|s_m_uni[0]~0_combout\)) # (!\sw_formatado[1]~8_combout\))) # (!\SW[16]~input_o\ & (\U2|s_m_uni\(1) & ((!\U2|s_m_uni[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|s_m_uni\(1),
	datac => \sw_formatado[1]~8_combout\,
	datad => \U2|s_m_uni[0]~0_combout\,
	combout => \U2|s_m_uni[1]~2_combout\);

-- Location: LCCOMB_X111_Y18_N22
\U2|s_m_uni[3]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[3]~3_combout\ = (!\SW[16]~input_o\ & (!\U2|en_m_dez~0_combout\ & (!\U2|tick_1min~1_combout\ & !\U2|tick_1min~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|en_m_dez~0_combout\,
	datac => \U2|tick_1min~1_combout\,
	datad => \U2|tick_1min~0_combout\,
	combout => \U2|s_m_uni[3]~3_combout\);

-- Location: LCCOMB_X111_Y18_N6
\U2|s_m_uni[1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[1]~4_combout\ = (\U2|s_m_uni[1]~2_combout\) # ((\U2|s_m_uni[3]~3_combout\ & (\U2|s_m_uni\(0) $ (\U2|s_m_uni\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni[1]~2_combout\,
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni[3]~3_combout\,
	combout => \U2|s_m_uni[1]~4_combout\);

-- Location: FF_X111_Y18_N7
\U2|s_m_uni[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_uni[1]~4_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_uni\(1));

-- Location: LCCOMB_X111_Y18_N8
\U2|Add1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add1~0_combout\ = \U2|s_m_uni\(2) $ (((\U2|s_m_uni\(1) & \U2|s_m_uni\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(1),
	datab => \U2|s_m_uni\(0),
	datad => \U2|s_m_uni\(2),
	combout => \U2|Add1~0_combout\);

-- Location: LCCOMB_X112_Y18_N12
\sw_formatado[2]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[2]~9_combout\ = (\SW[3]~input_o\) # (!\SW[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[2]~input_o\,
	datad => \SW[3]~input_o\,
	combout => \sw_formatado[2]~9_combout\);

-- Location: LCCOMB_X111_Y18_N4
\U2|s_m_uni[2]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[2]~5_combout\ = (\SW[16]~input_o\ & (((\U2|s_m_uni\(2) & !\U2|s_m_uni[0]~0_combout\)) # (!\sw_formatado[2]~9_combout\))) # (!\SW[16]~input_o\ & (\U2|s_m_uni\(2) & ((!\U2|s_m_uni[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|s_m_uni\(2),
	datac => \sw_formatado[2]~9_combout\,
	datad => \U2|s_m_uni[0]~0_combout\,
	combout => \U2|s_m_uni[2]~5_combout\);

-- Location: LCCOMB_X111_Y18_N16
\U2|s_m_uni[2]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[2]~6_combout\ = (\U2|s_m_uni[2]~5_combout\) # ((\U2|Add1~0_combout\ & \U2|s_m_uni[3]~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Add1~0_combout\,
	datac => \U2|s_m_uni[3]~3_combout\,
	datad => \U2|s_m_uni[2]~5_combout\,
	combout => \U2|s_m_uni[2]~6_combout\);

-- Location: FF_X111_Y18_N17
\U2|s_m_uni[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_uni[2]~6_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_uni\(2));

-- Location: LCCOMB_X111_Y18_N26
\U2|Add1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add1~1_combout\ = \U2|s_m_uni\(3) $ (((\U2|s_m_uni\(0) & (\U2|s_m_uni\(2) & \U2|s_m_uni\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(0),
	datab => \U2|s_m_uni\(2),
	datac => \U2|s_m_uni\(3),
	datad => \U2|s_m_uni\(1),
	combout => \U2|Add1~1_combout\);

-- Location: LCCOMB_X111_Y18_N12
\U2|s_m_uni[3]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[3]~7_combout\ = (\SW[16]~input_o\ & ((\SW[3]~input_o\) # ((\U2|s_m_uni\(3) & !\U2|s_m_uni[0]~0_combout\)))) # (!\SW[16]~input_o\ & (((\U2|s_m_uni\(3) & !\U2|s_m_uni[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \SW[3]~input_o\,
	datac => \U2|s_m_uni\(3),
	datad => \U2|s_m_uni[0]~0_combout\,
	combout => \U2|s_m_uni[3]~7_combout\);

-- Location: LCCOMB_X111_Y18_N10
\U2|s_m_uni[3]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_uni[3]~8_combout\ = (\U2|s_m_uni[3]~7_combout\) # ((\U2|Add1~1_combout\ & \U2|s_m_uni[3]~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Add1~1_combout\,
	datac => \U2|s_m_uni[3]~3_combout\,
	datad => \U2|s_m_uni[3]~7_combout\,
	combout => \U2|s_m_uni[3]~8_combout\);

-- Location: FF_X111_Y18_N11
\U2|s_m_uni[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_uni[3]~8_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_uni\(3));

-- Location: LCCOMB_X111_Y18_N20
\U2|en_m_dez~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|en_m_dez~0_combout\ = (\U2|s_m_uni\(3) & (\U2|s_m_uni\(0) & (!\U2|s_m_uni\(1) & !\U2|s_m_uni\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(3),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(2),
	combout => \U2|en_m_dez~0_combout\);

-- Location: LCCOMB_X108_Y17_N10
\U2|en_m_dez\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|en_m_dez~combout\ = (!\U2|tick_1min~0_combout\ & (!\U2|tick_1min~1_combout\ & \U2|en_m_dez~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|tick_1min~0_combout\,
	datac => \U2|tick_1min~1_combout\,
	datad => \U2|en_m_dez~0_combout\,
	combout => \U2|en_m_dez~combout\);

-- Location: LCCOMB_X109_Y17_N8
\U2|s_m_dez[2]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_dez[2]~4_combout\ = (\SW[16]~input_o\ & (\SW[6]~input_o\)) # (!\SW[16]~input_o\ & (((\U2|s_m_dez\(2) & !\U2|en_m_dez~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[6]~input_o\,
	datab => \U2|s_m_dez\(2),
	datac => \SW[16]~input_o\,
	datad => \U2|en_m_dez~combout\,
	combout => \U2|s_m_dez[2]~4_combout\);

-- Location: IOIBUF_X115_Y11_N8
\SW[5]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X115_Y18_N8
\SW[4]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: LCCOMB_X108_Y18_N16
\sw_formatado[4]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[4]~5_combout\ = (!\SW[4]~input_o\ & ((!\SW[6]~input_o\) # (!\SW[5]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[5]~input_o\,
	datac => \SW[6]~input_o\,
	datad => \SW[4]~input_o\,
	combout => \sw_formatado[4]~5_combout\);

-- Location: LCCOMB_X108_Y17_N24
\U2|s_m_dez[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_dez[0]~0_combout\ = (\SW[16]~input_o\ & (!\sw_formatado[4]~5_combout\)) # (!\SW[16]~input_o\ & ((\U2|s_m_dez\(0) $ (\U2|en_m_dez~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011101110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \sw_formatado[4]~5_combout\,
	datac => \U2|s_m_dez\(0),
	datad => \U2|en_m_dez~combout\,
	combout => \U2|s_m_dez[0]~0_combout\);

-- Location: FF_X108_Y17_N25
\U2|s_m_dez[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_dez[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_dez\(0));

-- Location: LCCOMB_X108_Y18_N2
\sw_formatado[5]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[5]~6_combout\ = (\SW[6]~input_o\) # (!\SW[5]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[5]~input_o\,
	datac => \SW[6]~input_o\,
	combout => \sw_formatado[5]~6_combout\);

-- Location: LCCOMB_X108_Y17_N20
\U2|s_m_dez[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_dez[1]~1_combout\ = (\SW[16]~input_o\ & (((!\sw_formatado[5]~6_combout\)))) # (!\SW[16]~input_o\ & (\U2|s_m_dez\(1) & ((!\U2|en_m_dez~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|s_m_dez\(1),
	datac => \sw_formatado[5]~6_combout\,
	datad => \U2|en_m_dez~combout\,
	combout => \U2|s_m_dez[1]~1_combout\);

-- Location: LCCOMB_X109_Y17_N18
\U2|s_m_dez[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_dez[1]~2_combout\ = (!\SW[16]~input_o\ & (!\U2|en_h_uni~0_combout\ & \U2|en_m_dez~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|en_h_uni~0_combout\,
	datad => \U2|en_m_dez~combout\,
	combout => \U2|s_m_dez[1]~2_combout\);

-- Location: LCCOMB_X108_Y17_N6
\U2|s_m_dez[1]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_dez[1]~3_combout\ = (\U2|s_m_dez[1]~1_combout\) # ((\U2|s_m_dez[1]~2_combout\ & (\U2|s_m_dez\(0) $ (\U2|s_m_dez\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(0),
	datab => \U2|s_m_dez[1]~1_combout\,
	datac => \U2|s_m_dez\(1),
	datad => \U2|s_m_dez[1]~2_combout\,
	combout => \U2|s_m_dez[1]~3_combout\);

-- Location: FF_X108_Y17_N7
\U2|s_m_dez[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_dez[1]~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_dez\(1));

-- Location: LCCOMB_X109_Y17_N10
\U2|Add2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add2~0_combout\ = (\U2|s_m_dez\(0) & \U2|s_m_dez\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_m_dez\(0),
	datad => \U2|s_m_dez\(1),
	combout => \U2|Add2~0_combout\);

-- Location: LCCOMB_X109_Y17_N6
\U2|s_m_dez[2]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_m_dez[2]~5_combout\ = (\U2|s_m_dez[2]~4_combout\) # ((\U2|s_m_dez[1]~2_combout\ & (\U2|Add2~0_combout\ $ (\U2|s_m_dez\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez[2]~4_combout\,
	datab => \U2|Add2~0_combout\,
	datac => \U2|s_m_dez\(2),
	datad => \U2|s_m_dez[1]~2_combout\,
	combout => \U2|s_m_dez[2]~5_combout\);

-- Location: FF_X109_Y17_N7
\U2|s_m_dez[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_m_dez[2]~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_dez\(2));

-- Location: LCCOMB_X109_Y17_N12
\U2|prox_m_dez~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|prox_m_dez~0_combout\ = \U2|s_m_dez\(3) $ (((\U2|s_m_dez\(2) & (\U2|Add2~0_combout\ & \U2|en_m_dez~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|Add2~0_combout\,
	datac => \U2|s_m_dez\(3),
	datad => \U2|en_m_dez~combout\,
	combout => \U2|prox_m_dez~0_combout\);

-- Location: FF_X109_Y17_N13
\U2|s_m_dez[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|prox_m_dez~0_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \SW[16]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_m_dez\(3));

-- Location: LCCOMB_X109_Y17_N0
\U2|en_h_uni~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|en_h_uni~0_combout\ = (!\U2|s_m_dez\(3) & (\U2|s_m_dez\(0) & (\U2|s_m_dez\(2) & !\U2|s_m_dez\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(3),
	datab => \U2|s_m_dez\(0),
	datac => \U2|s_m_dez\(2),
	datad => \U2|s_m_dez\(1),
	combout => \U2|en_h_uni~0_combout\);

-- Location: LCCOMB_X110_Y17_N16
\U2|en_h_uni\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|en_h_uni~combout\ = (\U2|en_h_uni~0_combout\ & (!\U2|tick_1min~1_combout\ & (!\U2|tick_1min~0_combout\ & \U2|en_m_dez~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|en_h_uni~0_combout\,
	datab => \U2|tick_1min~1_combout\,
	datac => \U2|tick_1min~0_combout\,
	datad => \U2|en_m_dez~0_combout\,
	combout => \U2|en_h_uni~combout\);

-- Location: LCCOMB_X111_Y17_N14
\U2|s_h_uni[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_uni[0]~0_combout\ = (\U2|en_h_uni~combout\) # (\SW[16]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|en_h_uni~combout\,
	datad => \SW[16]~input_o\,
	combout => \U2|s_h_uni[0]~0_combout\);

-- Location: FF_X111_Y17_N19
\U2|s_h_uni[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|prox_h_uni[1]~1_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U2|s_h_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_uni\(1));

-- Location: LCCOMB_X112_Y17_N4
\sw_formatado[10]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[10]~3_combout\ = (\SW[12]~input_o\) # ((\SW[10]~input_o\) # (!\SW[9]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[12]~input_o\,
	datac => \SW[10]~input_o\,
	datad => \SW[9]~input_o\,
	combout => \sw_formatado[10]~3_combout\);

-- Location: LCCOMB_X111_Y17_N24
\U2|Add3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add3~1_combout\ = \U2|s_h_uni\(2) $ (((\U2|s_h_uni\(1) & \U2|s_h_uni\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(0),
	combout => \U2|Add3~1_combout\);

-- Location: LCCOMB_X111_Y17_N8
\U2|prox_h_uni[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|prox_h_uni[2]~2_combout\ = (\sw_formatado[10]~3_combout\ & (((\U2|Add3~1_combout\ & !\U2|s_h_dez[0]~9_combout\)))) # (!\sw_formatado[10]~3_combout\ & ((\SW[16]~input_o\) # ((\U2|Add3~1_combout\ & !\U2|s_h_dez[0]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw_formatado[10]~3_combout\,
	datab => \SW[16]~input_o\,
	datac => \U2|Add3~1_combout\,
	datad => \U2|s_h_dez[0]~9_combout\,
	combout => \U2|prox_h_uni[2]~2_combout\);

-- Location: FF_X111_Y17_N9
\U2|s_h_uni[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|prox_h_uni[2]~2_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U2|s_h_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_uni\(2));

-- Location: LCCOMB_X112_Y17_N18
\sw_formatado[11]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[11]~4_combout\ = (\SW[12]~input_o\) # (!\SW[10]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[10]~input_o\,
	datad => \SW[12]~input_o\,
	combout => \sw_formatado[11]~4_combout\);

-- Location: LCCOMB_X111_Y17_N4
\U2|Add3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add3~2_combout\ = \U2|s_h_uni\(3) $ (((\U2|s_h_uni\(1) & (\U2|s_h_uni\(0) & \U2|s_h_uni\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \U2|Add3~2_combout\);

-- Location: LCCOMB_X111_Y17_N6
\U2|prox_h_uni[3]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|prox_h_uni[3]~3_combout\ = (\sw_formatado[11]~4_combout\ & (((\U2|Add3~2_combout\ & !\U2|s_h_dez[0]~9_combout\)))) # (!\sw_formatado[11]~4_combout\ & ((\SW[16]~input_o\) # ((\U2|Add3~2_combout\ & !\U2|s_h_dez[0]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw_formatado[11]~4_combout\,
	datab => \SW[16]~input_o\,
	datac => \U2|Add3~2_combout\,
	datad => \U2|s_h_dez[0]~9_combout\,
	combout => \U2|prox_h_uni[3]~3_combout\);

-- Location: FF_X111_Y17_N7
\U2|s_h_uni[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|prox_h_uni[3]~3_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U2|s_h_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_uni\(3));

-- Location: LCCOMB_X111_Y17_N30
\U2|Equal3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Equal3~0_combout\ = (!\U2|s_h_uni\(1) & (\U2|s_h_uni\(0) & (!\U2|s_h_uni\(2) & \U2|s_h_uni\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \U2|Equal3~0_combout\);

-- Location: LCCOMB_X107_Y17_N0
\U2|s_h_dez[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[0]~1_combout\ = (!\SW[16]~input_o\ & (((!\U2|Equal3~0_combout\ & !\U2|reseta_dia~2_combout\)) # (!\U2|en_h_uni~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|Equal3~0_combout\,
	datac => \U2|reseta_dia~2_combout\,
	datad => \U2|en_h_uni~combout\,
	combout => \U2|s_h_dez[0]~1_combout\);

-- Location: IOIBUF_X115_Y5_N15
\SW[11]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(11),
	o => \SW[11]~input_o\);

-- Location: LCCOMB_X108_Y17_N0
\U2|s_h_dez[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[0]~0_combout\ = (\SW[11]~input_o\ & (\SW[16]~input_o\ & !\SW[12]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[11]~input_o\,
	datac => \SW[16]~input_o\,
	datad => \SW[12]~input_o\,
	combout => \U2|s_h_dez[0]~0_combout\);

-- Location: LCCOMB_X107_Y17_N22
\U2|s_h_dez[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[0]~2_combout\ = (!\SW[16]~input_o\ & (\U2|Equal3~0_combout\ & (!\U2|reseta_dia~2_combout\ & \U2|en_h_uni~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datab => \U2|Equal3~0_combout\,
	datac => \U2|reseta_dia~2_combout\,
	datad => \U2|en_h_uni~combout\,
	combout => \U2|s_h_dez[0]~2_combout\);

-- Location: LCCOMB_X108_Y17_N12
\U2|s_h_dez[0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[0]~3_combout\ = (\U2|s_h_dez[0]~0_combout\) # ((\U2|s_h_dez\(0) & (\U2|s_h_dez[0]~1_combout\)) # (!\U2|s_h_dez\(0) & ((\U2|s_h_dez[0]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez[0]~1_combout\,
	datab => \U2|s_h_dez[0]~0_combout\,
	datac => \U2|s_h_dez\(0),
	datad => \U2|s_h_dez[0]~2_combout\,
	combout => \U2|s_h_dez[0]~3_combout\);

-- Location: FF_X108_Y17_N13
\U2|s_h_dez[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_h_dez[0]~3_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_dez\(0));

-- Location: LCCOMB_X107_Y17_N24
\U2|s_h_dez[1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[1]~4_combout\ = (\U2|s_h_dez\(1) & ((\U2|s_h_dez[0]~1_combout\) # ((!\U2|s_h_dez\(0) & \U2|s_h_dez[0]~2_combout\)))) # (!\U2|s_h_dez\(1) & (\U2|s_h_dez\(0) & (\U2|s_h_dez[0]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(1),
	datab => \U2|s_h_dez\(0),
	datac => \U2|s_h_dez[0]~2_combout\,
	datad => \U2|s_h_dez[0]~1_combout\,
	combout => \U2|s_h_dez[1]~4_combout\);

-- Location: LCCOMB_X107_Y17_N8
\U2|s_h_dez[1]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[1]~5_combout\ = (\U2|s_h_dez[1]~4_combout\) # ((\SW[16]~input_o\ & \SW[12]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[16]~input_o\,
	datac => \SW[12]~input_o\,
	datad => \U2|s_h_dez[1]~4_combout\,
	combout => \U2|s_h_dez[1]~5_combout\);

-- Location: FF_X107_Y17_N9
\U2|s_h_dez[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_h_dez[1]~5_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_dez\(1));

-- Location: LCCOMB_X110_Y17_N22
\U2|Add4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add4~0_combout\ = \U2|s_h_dez\(2) $ (((\U2|s_h_dez\(1) & \U2|s_h_dez\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U2|s_h_dez\(1),
	datac => \U2|s_h_dez\(0),
	datad => \U2|s_h_dez\(2),
	combout => \U2|Add4~0_combout\);

-- Location: LCCOMB_X110_Y17_N24
\U2|s_h_dez[2]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[2]~6_combout\ = (\U2|Equal3~0_combout\ & \U2|en_h_uni~combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|Equal3~0_combout\,
	datad => \U2|en_h_uni~combout\,
	combout => \U2|s_h_dez[2]~6_combout\);

-- Location: LCCOMB_X110_Y17_N20
\U2|s_h_dez[2]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[2]~7_combout\ = (\U2|s_h_dez[2]~6_combout\ & (\U2|Add4~0_combout\ & (!\U2|reseta_dia~2_combout\))) # (!\U2|s_h_dez[2]~6_combout\ & (((\U2|s_h_dez\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Add4~0_combout\,
	datab => \U2|reseta_dia~2_combout\,
	datac => \U2|s_h_dez\(2),
	datad => \U2|s_h_dez[2]~6_combout\,
	combout => \U2|s_h_dez[2]~7_combout\);

-- Location: FF_X110_Y17_N21
\U2|s_h_dez[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_h_dez[2]~7_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \SW[16]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_dez\(2));

-- Location: LCCOMB_X110_Y17_N10
\U2|Add4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|Add4~1_combout\ = \U2|s_h_dez\(3) $ (((\U2|s_h_dez\(1) & (\U2|s_h_dez\(0) & \U2|s_h_dez\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(1),
	datab => \U2|s_h_dez\(3),
	datac => \U2|s_h_dez\(0),
	datad => \U2|s_h_dez\(2),
	combout => \U2|Add4~1_combout\);

-- Location: LCCOMB_X110_Y17_N14
\U2|s_h_dez[3]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[3]~8_combout\ = (\U2|s_h_dez[2]~6_combout\ & (\U2|Add4~1_combout\ & (!\U2|reseta_dia~2_combout\))) # (!\U2|s_h_dez[2]~6_combout\ & (((\U2|s_h_dez\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|Add4~1_combout\,
	datab => \U2|reseta_dia~2_combout\,
	datac => \U2|s_h_dez\(3),
	datad => \U2|s_h_dez[2]~6_combout\,
	combout => \U2|s_h_dez[3]~8_combout\);

-- Location: FF_X110_Y17_N15
\U2|s_h_dez[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|s_h_dez[3]~8_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \SW[16]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_dez\(3));

-- Location: LCCOMB_X110_Y17_N4
\U2|reseta_dia~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|reseta_dia~1_combout\ = (\U2|s_h_uni\(1) & (!\U2|s_h_dez\(2) & (!\U2|s_h_dez\(3) & !\U2|s_h_uni\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_dez\(2),
	datac => \U2|s_h_dez\(3),
	datad => \U2|s_h_uni\(3),
	combout => \U2|reseta_dia~1_combout\);

-- Location: LCCOMB_X110_Y17_N6
\U2|reseta_dia~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|reseta_dia~0_combout\ = (!\U2|s_h_dez\(0) & (\U2|s_h_uni\(0) & (!\U2|s_h_uni\(2) & \U2|s_h_dez\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_dez\(1),
	combout => \U2|reseta_dia~0_combout\);

-- Location: LCCOMB_X110_Y17_N2
\U2|reseta_dia~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|reseta_dia~2_combout\ = (\U2|reseta_dia~1_combout\ & \U2|reseta_dia~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U2|reseta_dia~1_combout\,
	datad => \U2|reseta_dia~0_combout\,
	combout => \U2|reseta_dia~2_combout\);

-- Location: LCCOMB_X111_Y17_N0
\U2|s_h_dez[0]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|s_h_dez[0]~9_combout\ = (\SW[16]~input_o\) # ((\U2|en_h_uni~combout\ & ((\U2|reseta_dia~2_combout\) # (\U2|Equal3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|reseta_dia~2_combout\,
	datab => \SW[16]~input_o\,
	datac => \U2|en_h_uni~combout\,
	datad => \U2|Equal3~0_combout\,
	combout => \U2|s_h_dez[0]~9_combout\);

-- Location: LCCOMB_X111_Y17_N16
\U2|prox_h_uni[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U2|prox_h_uni[0]~0_combout\ = (\sw_formatado[8]~1_combout\ & (((!\U2|s_h_uni\(0) & !\U2|s_h_dez[0]~9_combout\)))) # (!\sw_formatado[8]~1_combout\ & ((\SW[16]~input_o\) # ((!\U2|s_h_uni\(0) & !\U2|s_h_dez[0]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sw_formatado[8]~1_combout\,
	datab => \SW[16]~input_o\,
	datac => \U2|s_h_uni\(0),
	datad => \U2|s_h_dez[0]~9_combout\,
	combout => \U2|prox_h_uni[0]~0_combout\);

-- Location: FF_X111_Y17_N17
\U2|s_h_uni[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U2|prox_h_uni[0]~0_combout\,
	clrn => \KEY[0]~input_o\,
	ena => \U2|s_h_uni[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U2|s_h_uni\(0));

-- Location: LCCOMB_X112_Y17_N6
\Equal1~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~5_combout\ = (reg_al1(9) & (!\U2|s_h_uni\(1) & (reg_al1(8) $ (\U2|s_h_uni\(0))))) # (!reg_al1(9) & (\U2|s_h_uni\(1) & (reg_al1(8) $ (\U2|s_h_uni\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(9),
	datab => reg_al1(8),
	datac => \U2|s_h_uni\(0),
	datad => \U2|s_h_uni\(1),
	combout => \Equal1~5_combout\);

-- Location: LCCOMB_X109_Y17_N22
\reg_al1[14]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al1[14]~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \reg_al1[14]~feeder_combout\);

-- Location: FF_X109_Y17_N23
\reg_al1[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al1[14]~feeder_combout\,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(14));

-- Location: LCCOMB_X108_Y17_N28
\sw_formatado[12]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \sw_formatado[12]~10_combout\ = (\SW[12]~input_o\) # (!\SW[11]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[11]~input_o\,
	datad => \SW[12]~input_o\,
	combout => \sw_formatado[12]~10_combout\);

-- Location: FF_X108_Y17_N29
\reg_al1[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \sw_formatado[12]~10_combout\,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(12));

-- Location: LCCOMB_X108_Y17_N14
\reg_al1[13]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al1[13]~1_combout\ = !\SW[12]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \SW[12]~input_o\,
	combout => \reg_al1[13]~1_combout\);

-- Location: FF_X108_Y17_N15
\reg_al1[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al1[13]~1_combout\,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(13));

-- Location: LCCOMB_X108_Y17_N22
\Equal1~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~7_combout\ = (\U2|s_h_dez\(0) & (!reg_al1(12) & (reg_al1(13) $ (\U2|s_h_dez\(1))))) # (!\U2|s_h_dez\(0) & (reg_al1(12) & (reg_al1(13) $ (\U2|s_h_dez\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => reg_al1(12),
	datac => reg_al1(13),
	datad => \U2|s_h_dez\(1),
	combout => \Equal1~7_combout\);

-- Location: LCCOMB_X109_Y18_N0
\Equal1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~8_combout\ = (\Equal1~7_combout\ & ((reg_al1(14) & (!\U2|s_h_dez\(2) & !\U2|s_h_dez\(3))) # (!reg_al1(14) & (\U2|s_h_dez\(2) & \U2|s_h_dez\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(14),
	datab => \U2|s_h_dez\(2),
	datac => \U2|s_h_dez\(3),
	datad => \Equal1~7_combout\,
	combout => \Equal1~8_combout\);

-- Location: FF_X112_Y17_N23
\reg_al1[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[11]~4_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(11));

-- Location: FF_X112_Y17_N21
\reg_al1[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[10]~3_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(10));

-- Location: LCCOMB_X112_Y17_N8
\Equal1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~6_combout\ = (reg_al1(11) & (!\U2|s_h_uni\(3) & (reg_al1(10) $ (\U2|s_h_uni\(2))))) # (!reg_al1(11) & (\U2|s_h_uni\(3) & (reg_al1(10) $ (\U2|s_h_uni\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(11),
	datab => reg_al1(10),
	datac => \U2|s_h_uni\(3),
	datad => \U2|s_h_uni\(2),
	combout => \Equal1~6_combout\);

-- Location: LCCOMB_X112_Y18_N26
\reg_al1[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al1[3]~12_combout\ = !\SW[3]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \SW[3]~input_o\,
	combout => \reg_al1[3]~12_combout\);

-- Location: FF_X112_Y18_N27
\reg_al1[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al1[3]~12_combout\,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(3));

-- Location: FF_X112_Y18_N29
\reg_al1[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[2]~9_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(2));

-- Location: LCCOMB_X112_Y18_N30
\Equal1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = (reg_al1(3) & (!\U2|s_m_uni\(3) & (reg_al1(2) $ (\U2|s_m_uni\(2))))) # (!reg_al1(3) & (\U2|s_m_uni\(3) & (reg_al1(2) $ (\U2|s_m_uni\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(3),
	datab => reg_al1(2),
	datac => \U2|s_m_uni\(2),
	datad => \U2|s_m_uni\(3),
	combout => \Equal1~1_combout\);

-- Location: FF_X108_Y17_N5
\reg_al1[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[4]~5_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(4));

-- Location: FF_X108_Y17_N9
\reg_al1[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[5]~6_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(5));

-- Location: LCCOMB_X108_Y17_N16
\Equal1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~2_combout\ = (\U2|s_m_dez\(1) & (!reg_al1(5) & (reg_al1(4) $ (\U2|s_m_dez\(0))))) # (!\U2|s_m_dez\(1) & (reg_al1(5) & (reg_al1(4) $ (\U2|s_m_dez\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(1),
	datab => reg_al1(4),
	datac => reg_al1(5),
	datad => \U2|s_m_dez\(0),
	combout => \Equal1~2_combout\);

-- Location: FF_X112_Y18_N11
\reg_al1[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[1]~8_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(1));

-- Location: FF_X112_Y18_N5
\reg_al1[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[0]~7_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(0));

-- Location: LCCOMB_X112_Y18_N8
\Equal1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (reg_al1(1) & (!\U2|s_m_uni\(1) & (reg_al1(0) $ (\U2|s_m_uni\(0))))) # (!reg_al1(1) & (\U2|s_m_uni\(1) & (reg_al1(0) $ (\U2|s_m_uni\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(1),
	datab => reg_al1(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(0),
	combout => \Equal1~0_combout\);

-- Location: LCCOMB_X109_Y17_N28
\reg_al1[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al1[6]~8_combout\ = !\SW[6]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \SW[6]~input_o\,
	combout => \reg_al1[6]~8_combout\);

-- Location: FF_X109_Y17_N29
\reg_al1[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al1[6]~8_combout\,
	ena => \ALT_INV_KEY[2]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al1(6));

-- Location: LCCOMB_X109_Y17_N2
\Equal1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~3_combout\ = (\U2|s_m_dez\(3) & (!reg_al1(14) & (reg_al1(6) $ (\U2|s_m_dez\(2))))) # (!\U2|s_m_dez\(3) & (reg_al1(14) & (reg_al1(6) $ (\U2|s_m_dez\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(3),
	datab => reg_al1(6),
	datac => reg_al1(14),
	datad => \U2|s_m_dez\(2),
	combout => \Equal1~3_combout\);

-- Location: LCCOMB_X109_Y18_N2
\Equal1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~4_combout\ = (\Equal1~1_combout\ & (\Equal1~2_combout\ & (\Equal1~0_combout\ & \Equal1~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~1_combout\,
	datab => \Equal1~2_combout\,
	datac => \Equal1~0_combout\,
	datad => \Equal1~3_combout\,
	combout => \Equal1~4_combout\);

-- Location: LCCOMB_X109_Y18_N10
\Equal1~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal1~9_combout\ = (\Equal1~5_combout\ & (\Equal1~8_combout\ & (\Equal1~6_combout\ & \Equal1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~5_combout\,
	datab => \Equal1~8_combout\,
	datac => \Equal1~6_combout\,
	datad => \Equal1~4_combout\,
	combout => \Equal1~9_combout\);

-- Location: IOIBUF_X115_Y53_N15
\KEY[1]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(1),
	o => \KEY[1]~input_o\);

-- Location: LCCOMB_X114_Y19_N12
\U3|contador[0]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[0]~20_combout\ = \U3|contador\(0) $ (VCC)
-- \U3|contador[0]~21\ = CARRY(\U3|contador\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(0),
	datad => VCC,
	combout => \U3|contador[0]~20_combout\,
	cout => \U3|contador[0]~21\);

-- Location: LCCOMB_X114_Y18_N30
\U3|contador[1]~52\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[1]~52_combout\ = (\KEY[1]~input_o\ $ (\U3|estado_btn~q\)) # (!\U3|LessThan0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY[1]~input_o\,
	datab => \U3|estado_btn~q\,
	datad => \U3|LessThan0~4_combout\,
	combout => \U3|contador[1]~52_combout\);

-- Location: FF_X114_Y19_N13
\U3|contador[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[0]~20_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(0));

-- Location: LCCOMB_X114_Y19_N14
\U3|contador[1]~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[1]~22_combout\ = (\U3|contador\(1) & (!\U3|contador[0]~21\)) # (!\U3|contador\(1) & ((\U3|contador[0]~21\) # (GND)))
-- \U3|contador[1]~23\ = CARRY((!\U3|contador[0]~21\) # (!\U3|contador\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(1),
	datad => VCC,
	cin => \U3|contador[0]~21\,
	combout => \U3|contador[1]~22_combout\,
	cout => \U3|contador[1]~23\);

-- Location: FF_X114_Y19_N15
\U3|contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[1]~22_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(1));

-- Location: LCCOMB_X114_Y19_N16
\U3|contador[2]~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[2]~24_combout\ = (\U3|contador\(2) & (\U3|contador[1]~23\ $ (GND))) # (!\U3|contador\(2) & (!\U3|contador[1]~23\ & VCC))
-- \U3|contador[2]~25\ = CARRY((\U3|contador\(2) & !\U3|contador[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(2),
	datad => VCC,
	cin => \U3|contador[1]~23\,
	combout => \U3|contador[2]~24_combout\,
	cout => \U3|contador[2]~25\);

-- Location: FF_X114_Y19_N17
\U3|contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[2]~24_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(2));

-- Location: LCCOMB_X114_Y19_N18
\U3|contador[3]~26\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[3]~26_combout\ = (\U3|contador\(3) & (!\U3|contador[2]~25\)) # (!\U3|contador\(3) & ((\U3|contador[2]~25\) # (GND)))
-- \U3|contador[3]~27\ = CARRY((!\U3|contador[2]~25\) # (!\U3|contador\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(3),
	datad => VCC,
	cin => \U3|contador[2]~25\,
	combout => \U3|contador[3]~26_combout\,
	cout => \U3|contador[3]~27\);

-- Location: FF_X114_Y19_N19
\U3|contador[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[3]~26_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(3));

-- Location: LCCOMB_X114_Y19_N20
\U3|contador[4]~28\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[4]~28_combout\ = (\U3|contador\(4) & (\U3|contador[3]~27\ $ (GND))) # (!\U3|contador\(4) & (!\U3|contador[3]~27\ & VCC))
-- \U3|contador[4]~29\ = CARRY((\U3|contador\(4) & !\U3|contador[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(4),
	datad => VCC,
	cin => \U3|contador[3]~27\,
	combout => \U3|contador[4]~28_combout\,
	cout => \U3|contador[4]~29\);

-- Location: FF_X114_Y19_N21
\U3|contador[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[4]~28_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(4));

-- Location: LCCOMB_X114_Y19_N22
\U3|contador[5]~30\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[5]~30_combout\ = (\U3|contador\(5) & (!\U3|contador[4]~29\)) # (!\U3|contador\(5) & ((\U3|contador[4]~29\) # (GND)))
-- \U3|contador[5]~31\ = CARRY((!\U3|contador[4]~29\) # (!\U3|contador\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(5),
	datad => VCC,
	cin => \U3|contador[4]~29\,
	combout => \U3|contador[5]~30_combout\,
	cout => \U3|contador[5]~31\);

-- Location: FF_X114_Y19_N23
\U3|contador[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[5]~30_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(5));

-- Location: LCCOMB_X114_Y19_N24
\U3|contador[6]~32\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[6]~32_combout\ = (\U3|contador\(6) & (\U3|contador[5]~31\ $ (GND))) # (!\U3|contador\(6) & (!\U3|contador[5]~31\ & VCC))
-- \U3|contador[6]~33\ = CARRY((\U3|contador\(6) & !\U3|contador[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(6),
	datad => VCC,
	cin => \U3|contador[5]~31\,
	combout => \U3|contador[6]~32_combout\,
	cout => \U3|contador[6]~33\);

-- Location: FF_X114_Y19_N25
\U3|contador[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[6]~32_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(6));

-- Location: LCCOMB_X114_Y19_N26
\U3|contador[7]~34\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[7]~34_combout\ = (\U3|contador\(7) & (!\U3|contador[6]~33\)) # (!\U3|contador\(7) & ((\U3|contador[6]~33\) # (GND)))
-- \U3|contador[7]~35\ = CARRY((!\U3|contador[6]~33\) # (!\U3|contador\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(7),
	datad => VCC,
	cin => \U3|contador[6]~33\,
	combout => \U3|contador[7]~34_combout\,
	cout => \U3|contador[7]~35\);

-- Location: FF_X114_Y19_N27
\U3|contador[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[7]~34_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(7));

-- Location: LCCOMB_X114_Y19_N28
\U3|contador[8]~36\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[8]~36_combout\ = (\U3|contador\(8) & (\U3|contador[7]~35\ $ (GND))) # (!\U3|contador\(8) & (!\U3|contador[7]~35\ & VCC))
-- \U3|contador[8]~37\ = CARRY((\U3|contador\(8) & !\U3|contador[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(8),
	datad => VCC,
	cin => \U3|contador[7]~35\,
	combout => \U3|contador[8]~36_combout\,
	cout => \U3|contador[8]~37\);

-- Location: FF_X114_Y19_N29
\U3|contador[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[8]~36_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(8));

-- Location: LCCOMB_X114_Y19_N30
\U3|contador[9]~38\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[9]~38_combout\ = (\U3|contador\(9) & (!\U3|contador[8]~37\)) # (!\U3|contador\(9) & ((\U3|contador[8]~37\) # (GND)))
-- \U3|contador[9]~39\ = CARRY((!\U3|contador[8]~37\) # (!\U3|contador\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(9),
	datad => VCC,
	cin => \U3|contador[8]~37\,
	combout => \U3|contador[9]~38_combout\,
	cout => \U3|contador[9]~39\);

-- Location: FF_X114_Y19_N31
\U3|contador[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[9]~38_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(9));

-- Location: LCCOMB_X114_Y18_N0
\U3|contador[10]~40\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[10]~40_combout\ = (\U3|contador\(10) & (\U3|contador[9]~39\ $ (GND))) # (!\U3|contador\(10) & (!\U3|contador[9]~39\ & VCC))
-- \U3|contador[10]~41\ = CARRY((\U3|contador\(10) & !\U3|contador[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(10),
	datad => VCC,
	cin => \U3|contador[9]~39\,
	combout => \U3|contador[10]~40_combout\,
	cout => \U3|contador[10]~41\);

-- Location: FF_X114_Y18_N1
\U3|contador[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[10]~40_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(10));

-- Location: LCCOMB_X114_Y18_N2
\U3|contador[11]~42\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[11]~42_combout\ = (\U3|contador\(11) & (!\U3|contador[10]~41\)) # (!\U3|contador\(11) & ((\U3|contador[10]~41\) # (GND)))
-- \U3|contador[11]~43\ = CARRY((!\U3|contador[10]~41\) # (!\U3|contador\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(11),
	datad => VCC,
	cin => \U3|contador[10]~41\,
	combout => \U3|contador[11]~42_combout\,
	cout => \U3|contador[11]~43\);

-- Location: FF_X114_Y18_N3
\U3|contador[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[11]~42_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(11));

-- Location: LCCOMB_X114_Y18_N4
\U3|contador[12]~44\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[12]~44_combout\ = (\U3|contador\(12) & (\U3|contador[11]~43\ $ (GND))) # (!\U3|contador\(12) & (!\U3|contador[11]~43\ & VCC))
-- \U3|contador[12]~45\ = CARRY((\U3|contador\(12) & !\U3|contador[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(12),
	datad => VCC,
	cin => \U3|contador[11]~43\,
	combout => \U3|contador[12]~44_combout\,
	cout => \U3|contador[12]~45\);

-- Location: FF_X114_Y18_N5
\U3|contador[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[12]~44_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(12));

-- Location: LCCOMB_X114_Y18_N6
\U3|contador[13]~46\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[13]~46_combout\ = (\U3|contador\(13) & (!\U3|contador[12]~45\)) # (!\U3|contador\(13) & ((\U3|contador[12]~45\) # (GND)))
-- \U3|contador[13]~47\ = CARRY((!\U3|contador[12]~45\) # (!\U3|contador\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(13),
	datad => VCC,
	cin => \U3|contador[12]~45\,
	combout => \U3|contador[13]~46_combout\,
	cout => \U3|contador[13]~47\);

-- Location: FF_X114_Y18_N7
\U3|contador[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[13]~46_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(13));

-- Location: LCCOMB_X114_Y18_N8
\U3|contador[14]~48\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[14]~48_combout\ = (\U3|contador\(14) & (\U3|contador[13]~47\ $ (GND))) # (!\U3|contador\(14) & (!\U3|contador[13]~47\ & VCC))
-- \U3|contador[14]~49\ = CARRY((\U3|contador\(14) & !\U3|contador[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(14),
	datad => VCC,
	cin => \U3|contador[13]~47\,
	combout => \U3|contador[14]~48_combout\,
	cout => \U3|contador[14]~49\);

-- Location: FF_X114_Y18_N9
\U3|contador[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[14]~48_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(14));

-- Location: LCCOMB_X114_Y18_N10
\U3|contador[15]~50\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[15]~50_combout\ = (\U3|contador\(15) & (!\U3|contador[14]~49\)) # (!\U3|contador\(15) & ((\U3|contador[14]~49\) # (GND)))
-- \U3|contador[15]~51\ = CARRY((!\U3|contador[14]~49\) # (!\U3|contador\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(15),
	datad => VCC,
	cin => \U3|contador[14]~49\,
	combout => \U3|contador[15]~50_combout\,
	cout => \U3|contador[15]~51\);

-- Location: FF_X114_Y18_N11
\U3|contador[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[15]~50_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(15));

-- Location: LCCOMB_X114_Y18_N12
\U3|contador[16]~53\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[16]~53_combout\ = (\U3|contador\(16) & (\U3|contador[15]~51\ $ (GND))) # (!\U3|contador\(16) & (!\U3|contador[15]~51\ & VCC))
-- \U3|contador[16]~54\ = CARRY((\U3|contador\(16) & !\U3|contador[15]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(16),
	datad => VCC,
	cin => \U3|contador[15]~51\,
	combout => \U3|contador[16]~53_combout\,
	cout => \U3|contador[16]~54\);

-- Location: FF_X114_Y18_N13
\U3|contador[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[16]~53_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(16));

-- Location: LCCOMB_X114_Y18_N14
\U3|contador[17]~55\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[17]~55_combout\ = (\U3|contador\(17) & (!\U3|contador[16]~54\)) # (!\U3|contador\(17) & ((\U3|contador[16]~54\) # (GND)))
-- \U3|contador[17]~56\ = CARRY((!\U3|contador[16]~54\) # (!\U3|contador\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U3|contador\(17),
	datad => VCC,
	cin => \U3|contador[16]~54\,
	combout => \U3|contador[17]~55_combout\,
	cout => \U3|contador[17]~56\);

-- Location: FF_X114_Y18_N15
\U3|contador[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[17]~55_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(17));

-- Location: LCCOMB_X114_Y18_N16
\U3|contador[18]~57\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[18]~57_combout\ = (\U3|contador\(18) & (\U3|contador[17]~56\ $ (GND))) # (!\U3|contador\(18) & (!\U3|contador[17]~56\ & VCC))
-- \U3|contador[18]~58\ = CARRY((\U3|contador\(18) & !\U3|contador[17]~56\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(18),
	datad => VCC,
	cin => \U3|contador[17]~56\,
	combout => \U3|contador[18]~57_combout\,
	cout => \U3|contador[18]~58\);

-- Location: FF_X114_Y18_N17
\U3|contador[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[18]~57_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(18));

-- Location: LCCOMB_X114_Y18_N18
\U3|contador[19]~59\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|contador[19]~59_combout\ = \U3|contador\(19) $ (\U3|contador[18]~58\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(19),
	cin => \U3|contador[18]~58\,
	combout => \U3|contador[19]~59_combout\);

-- Location: FF_X114_Y18_N19
\U3|contador[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|contador[19]~59_combout\,
	sclr => \U3|contador[1]~52_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|contador\(19));

-- Location: LCCOMB_X114_Y18_N28
\U3|LessThan0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|LessThan0~2_combout\ = (!\U3|contador\(13) & (!\U3|contador\(11) & (!\U3|contador\(12) & !\U3|contador\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(13),
	datab => \U3|contador\(11),
	datac => \U3|contador\(12),
	datad => \U3|contador\(10),
	combout => \U3|LessThan0~2_combout\);

-- Location: LCCOMB_X114_Y18_N26
\U3|LessThan0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|LessThan0~0_combout\ = (((!\U3|contador\(14) & !\U3|contador\(15))) # (!\U3|contador\(16))) # (!\U3|contador\(17))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(14),
	datab => \U3|contador\(15),
	datac => \U3|contador\(17),
	datad => \U3|contador\(16),
	combout => \U3|LessThan0~0_combout\);

-- Location: LCCOMB_X114_Y19_N8
\U3|LessThan0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|LessThan0~1_combout\ = ((!\U3|contador\(7) & (!\U3|contador\(6) & !\U3|contador\(8)))) # (!\U3|contador\(9))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(7),
	datab => \U3|contador\(6),
	datac => \U3|contador\(9),
	datad => \U3|contador\(8),
	combout => \U3|LessThan0~1_combout\);

-- Location: LCCOMB_X114_Y18_N22
\U3|LessThan0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|LessThan0~3_combout\ = (\U3|LessThan0~0_combout\) # ((!\U3|contador\(15) & (\U3|LessThan0~2_combout\ & \U3|LessThan0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(15),
	datab => \U3|LessThan0~2_combout\,
	datac => \U3|LessThan0~0_combout\,
	datad => \U3|LessThan0~1_combout\,
	combout => \U3|LessThan0~3_combout\);

-- Location: LCCOMB_X114_Y18_N20
\U3|LessThan0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|LessThan0~4_combout\ = ((\U3|LessThan0~3_combout\) # (!\U3|contador\(19))) # (!\U3|contador\(18))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U3|contador\(18),
	datab => \U3|contador\(19),
	datac => \U3|LessThan0~3_combout\,
	combout => \U3|LessThan0~4_combout\);

-- Location: LCCOMB_X114_Y18_N24
\U3|estado_btn~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U3|estado_btn~0_combout\ = (\U3|LessThan0~4_combout\ & ((\U3|estado_btn~q\))) # (!\U3|LessThan0~4_combout\ & (!\KEY[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \KEY[1]~input_o\,
	datac => \U3|estado_btn~q\,
	datad => \U3|LessThan0~4_combout\,
	combout => \U3|estado_btn~0_combout\);

-- Location: FF_X114_Y18_N25
\U3|estado_btn\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U3|estado_btn~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U3|estado_btn~q\);

-- Location: LCCOMB_X111_Y17_N10
\reg_al2[10]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al2[10]~feeder_combout\ = \sw_formatado[10]~3_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \sw_formatado[10]~3_combout\,
	combout => \reg_al2[10]~feeder_combout\);

-- Location: IOIBUF_X115_Y35_N22
\KEY[3]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_KEY(3),
	o => \KEY[3]~input_o\);

-- Location: FF_X111_Y17_N11
\reg_al2[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al2[10]~feeder_combout\,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(10));

-- Location: FF_X111_Y17_N29
\reg_al2[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[11]~4_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(11));

-- Location: LCCOMB_X111_Y17_N12
\Equal2~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~6_combout\ = (reg_al2(10) & (!\U2|s_h_uni\(2) & (reg_al2(11) $ (\U2|s_h_uni\(3))))) # (!reg_al2(10) & (\U2|s_h_uni\(2) & (reg_al2(11) $ (\U2|s_h_uni\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(10),
	datab => reg_al2(11),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \Equal2~6_combout\);

-- Location: LCCOMB_X111_Y17_N22
\reg_al2[8]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al2[8]~feeder_combout\ = \sw_formatado[8]~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \sw_formatado[8]~1_combout\,
	combout => \reg_al2[8]~feeder_combout\);

-- Location: FF_X111_Y17_N23
\reg_al2[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al2[8]~feeder_combout\,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(8));

-- Location: FF_X111_Y17_N25
\reg_al2[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[9]~2_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(9));

-- Location: LCCOMB_X111_Y17_N26
\Equal2~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~5_combout\ = (reg_al2(8) & (!\U2|s_h_uni\(0) & (\U2|s_h_uni\(1) $ (reg_al2(9))))) # (!reg_al2(8) & (\U2|s_h_uni\(0) & (\U2|s_h_uni\(1) $ (reg_al2(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(8),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(1),
	datad => reg_al2(9),
	combout => \Equal2~5_combout\);

-- Location: FF_X109_Y18_N29
\reg_al2[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[5]~6_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(5));

-- Location: FF_X109_Y18_N23
\reg_al2[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[4]~5_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(4));

-- Location: LCCOMB_X109_Y18_N22
\Equal2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~2_combout\ = (\U2|s_m_dez\(0) & (!reg_al2(4) & (reg_al2(5) $ (\U2|s_m_dez\(1))))) # (!\U2|s_m_dez\(0) & (reg_al2(4) & (reg_al2(5) $ (\U2|s_m_dez\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(0),
	datab => reg_al2(5),
	datac => reg_al2(4),
	datad => \U2|s_m_dez\(1),
	combout => \Equal2~2_combout\);

-- Location: FF_X111_Y18_N5
\reg_al2[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[2]~9_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(2));

-- Location: LCCOMB_X111_Y18_N14
\reg_al2[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al2[3]~12_combout\ = !\SW[3]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[3]~input_o\,
	combout => \reg_al2[3]~12_combout\);

-- Location: FF_X111_Y18_N15
\reg_al2[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al2[3]~12_combout\,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(3));

-- Location: LCCOMB_X111_Y18_N30
\Equal2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = (\U2|s_m_uni\(3) & (!reg_al2(3) & (reg_al2(2) $ (\U2|s_m_uni\(2))))) # (!\U2|s_m_uni\(3) & (reg_al2(3) & (reg_al2(2) $ (\U2|s_m_uni\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(3),
	datab => reg_al2(2),
	datac => reg_al2(3),
	datad => \U2|s_m_uni\(2),
	combout => \Equal2~1_combout\);

-- Location: LCCOMB_X109_Y18_N4
\reg_al2[14]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al2[14]~feeder_combout\ = VCC

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \reg_al2[14]~feeder_combout\);

-- Location: FF_X109_Y18_N5
\reg_al2[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al2[14]~feeder_combout\,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(14));

-- Location: LCCOMB_X108_Y18_N26
\reg_al2[6]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al2[6]~8_combout\ = !\SW[6]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[6]~input_o\,
	combout => \reg_al2[6]~8_combout\);

-- Location: FF_X109_Y18_N31
\reg_al2[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \reg_al2[6]~8_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(6));

-- Location: LCCOMB_X109_Y18_N30
\Equal2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~3_combout\ = (reg_al2(14) & (!\U2|s_m_dez\(3) & (\U2|s_m_dez\(2) $ (reg_al2(6))))) # (!reg_al2(14) & (\U2|s_m_dez\(3) & (\U2|s_m_dez\(2) $ (reg_al2(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(14),
	datab => \U2|s_m_dez\(2),
	datac => reg_al2(6),
	datad => \U2|s_m_dez\(3),
	combout => \Equal2~3_combout\);

-- Location: FF_X111_Y18_N3
\reg_al2[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[1]~8_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(1));

-- Location: FF_X111_Y18_N9
\reg_al2[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[0]~7_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(0));

-- Location: LCCOMB_X111_Y18_N0
\Equal2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = (\U2|s_m_uni\(1) & (!reg_al2(1) & (reg_al2(0) $ (\U2|s_m_uni\(0))))) # (!\U2|s_m_uni\(1) & (reg_al2(1) & (reg_al2(0) $ (\U2|s_m_uni\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(1),
	datab => reg_al2(1),
	datac => reg_al2(0),
	datad => \U2|s_m_uni\(0),
	combout => \Equal2~0_combout\);

-- Location: LCCOMB_X109_Y18_N8
\Equal2~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~4_combout\ = (\Equal2~2_combout\ & (\Equal2~1_combout\ & (\Equal2~3_combout\ & \Equal2~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~2_combout\,
	datab => \Equal2~1_combout\,
	datac => \Equal2~3_combout\,
	datad => \Equal2~0_combout\,
	combout => \Equal2~4_combout\);

-- Location: LCCOMB_X108_Y18_N12
\reg_al2[13]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \reg_al2[13]~1_combout\ = !\SW[12]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[12]~input_o\,
	combout => \reg_al2[13]~1_combout\);

-- Location: FF_X108_Y18_N13
\reg_al2[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \reg_al2[13]~1_combout\,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(13));

-- Location: FF_X108_Y18_N9
\reg_al2[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \sw_formatado[12]~10_combout\,
	sload => VCC,
	ena => \ALT_INV_KEY[3]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => reg_al2(12));

-- Location: LCCOMB_X108_Y18_N14
\Equal2~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~7_combout\ = (reg_al2(13) & (!\U2|s_h_dez\(1) & (reg_al2(12) $ (\U2|s_h_dez\(0))))) # (!reg_al2(13) & (\U2|s_h_dez\(1) & (reg_al2(12) $ (\U2|s_h_dez\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(13),
	datab => reg_al2(12),
	datac => \U2|s_h_dez\(1),
	datad => \U2|s_h_dez\(0),
	combout => \Equal2~7_combout\);

-- Location: LCCOMB_X109_Y18_N6
\Equal2~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~8_combout\ = (\Equal2~7_combout\ & ((reg_al2(14) & (!\U2|s_h_dez\(2) & !\U2|s_h_dez\(3))) # (!reg_al2(14) & (\U2|s_h_dez\(2) & \U2|s_h_dez\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(14),
	datab => \U2|s_h_dez\(2),
	datac => \U2|s_h_dez\(3),
	datad => \Equal2~7_combout\,
	combout => \Equal2~8_combout\);

-- Location: LCCOMB_X109_Y18_N16
\Equal2~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~9_combout\ = (\Equal2~6_combout\ & (\Equal2~5_combout\ & (\Equal2~4_combout\ & \Equal2~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~6_combout\,
	datab => \Equal2~5_combout\,
	datac => \Equal2~4_combout\,
	datad => \Equal2~8_combout\,
	combout => \Equal2~9_combout\);

-- Location: LCCOMB_X109_Y18_N28
\U4|process_0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|process_0~0_combout\ = (\Equal1~9_combout\) # ((\U3|estado_btn~q\) # (\Equal2~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal1~9_combout\,
	datab => \U3|estado_btn~q\,
	datad => \Equal2~9_combout\,
	combout => \U4|process_0~0_combout\);

-- Location: LCCOMB_X109_Y18_N26
\U4|Selector0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector0~0_combout\ = (!\U4|Selector3~4_combout\ & ((\U4|estado_atual.ESPERA~q\) # (\U4|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Selector3~4_combout\,
	datac => \U4|estado_atual.ESPERA~q\,
	datad => \U4|process_0~0_combout\,
	combout => \U4|Selector0~0_combout\);

-- Location: FF_X109_Y18_N27
\U4|estado_atual.ESPERA\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|Selector0~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|estado_atual.ESPERA~q\);

-- Location: LCCOMB_X110_Y18_N12
\U4|cont_seg[1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[1]~8_combout\ = (\U4|cont_seg\(1) & (!\U4|cont_seg[0]~7\)) # (!\U4|cont_seg\(1) & ((\U4|cont_seg[0]~7\) # (GND)))
-- \U4|cont_seg[1]~9\ = CARRY((!\U4|cont_seg[0]~7\) # (!\U4|cont_seg\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U4|cont_seg\(1),
	datad => VCC,
	cin => \U4|cont_seg[0]~7\,
	combout => \U4|cont_seg[1]~8_combout\,
	cout => \U4|cont_seg[1]~9\);

-- Location: LCCOMB_X110_Y18_N14
\U4|cont_seg[2]~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[2]~14_combout\ = (\U4|cont_seg\(2) & (\U4|cont_seg[1]~9\ $ (GND))) # (!\U4|cont_seg\(2) & (!\U4|cont_seg[1]~9\ & VCC))
-- \U4|cont_seg[2]~15\ = CARRY((\U4|cont_seg\(2) & !\U4|cont_seg[1]~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U4|cont_seg\(2),
	datad => VCC,
	cin => \U4|cont_seg[1]~9\,
	combout => \U4|cont_seg[2]~14_combout\,
	cout => \U4|cont_seg[2]~15\);

-- Location: LCCOMB_X110_Y18_N26
\U4|cont_seg[3]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[3]~13_combout\ = (\U4|estado_atual.ESPERA~q\) # ((\U3|estado_btn~q\) # ((\Equal2~9_combout\) # (\Equal1~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|estado_atual.ESPERA~q\,
	datab => \U3|estado_btn~q\,
	datac => \Equal2~9_combout\,
	datad => \Equal1~9_combout\,
	combout => \U4|cont_seg[3]~13_combout\);

-- Location: FF_X110_Y18_N15
\U4|cont_seg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|cont_seg[2]~14_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U4|cont_seg[3]~12_combout\,
	ena => \U4|cont_seg[3]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|cont_seg\(2));

-- Location: LCCOMB_X110_Y18_N16
\U4|cont_seg[3]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[3]~16_combout\ = (\U4|cont_seg\(3) & (!\U4|cont_seg[2]~15\)) # (!\U4|cont_seg\(3) & ((\U4|cont_seg[2]~15\) # (GND)))
-- \U4|cont_seg[3]~17\ = CARRY((!\U4|cont_seg[2]~15\) # (!\U4|cont_seg\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U4|cont_seg\(3),
	datad => VCC,
	cin => \U4|cont_seg[2]~15\,
	combout => \U4|cont_seg[3]~16_combout\,
	cout => \U4|cont_seg[3]~17\);

-- Location: FF_X110_Y18_N17
\U4|cont_seg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|cont_seg[3]~16_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U4|cont_seg[3]~12_combout\,
	ena => \U4|cont_seg[3]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|cont_seg\(3));

-- Location: LCCOMB_X110_Y18_N18
\U4|cont_seg[4]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[4]~18_combout\ = (\U4|cont_seg\(4) & (\U4|cont_seg[3]~17\ $ (GND))) # (!\U4|cont_seg\(4) & (!\U4|cont_seg[3]~17\ & VCC))
-- \U4|cont_seg[4]~19\ = CARRY((\U4|cont_seg\(4) & !\U4|cont_seg[3]~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U4|cont_seg\(4),
	datad => VCC,
	cin => \U4|cont_seg[3]~17\,
	combout => \U4|cont_seg[4]~18_combout\,
	cout => \U4|cont_seg[4]~19\);

-- Location: FF_X110_Y18_N19
\U4|cont_seg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|cont_seg[4]~18_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U4|cont_seg[3]~12_combout\,
	ena => \U4|cont_seg[3]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|cont_seg\(4));

-- Location: LCCOMB_X110_Y18_N20
\U4|cont_seg[5]~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[5]~20_combout\ = \U4|cont_seg[4]~19\ $ (\U4|cont_seg\(5))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U4|cont_seg\(5),
	cin => \U4|cont_seg[4]~19\,
	combout => \U4|cont_seg[5]~20_combout\);

-- Location: FF_X110_Y18_N21
\U4|cont_seg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|cont_seg[5]~20_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U4|cont_seg[3]~12_combout\,
	ena => \U4|cont_seg[3]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|cont_seg\(5));

-- Location: LCCOMB_X110_Y18_N4
\U4|LessThan0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|LessThan0~1_combout\ = (\U4|cont_seg\(5)) # ((\U4|cont_seg\(4)) # ((\U4|cont_seg\(2)) # (\U4|cont_seg\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|cont_seg\(5),
	datab => \U4|cont_seg\(4),
	datac => \U4|cont_seg\(2),
	datad => \U4|cont_seg\(3),
	combout => \U4|LessThan0~1_combout\);

-- Location: LCCOMB_X108_Y18_N10
\U4|Selector3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~0_combout\ = (\U1|tick_1sec~q\ & (\U4|estado_atual.ALIMENTAR~q\ & \U4|LessThan0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|tick_1sec~q\,
	datac => \U4|estado_atual.ALIMENTAR~q\,
	datad => \U4|LessThan0~1_combout\,
	combout => \U4|Selector3~0_combout\);

-- Location: LCCOMB_X108_Y18_N4
\U4|Selector3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~1_combout\ = (!\U4|Selector3~0_combout\ & (((!\U4|LessThan1~0_combout\) # (!\U4|estado_atual.HIDRATAR~q\)) # (!\U1|tick_1sec~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U1|tick_1sec~q\,
	datab => \U4|estado_atual.HIDRATAR~q\,
	datac => \U4|LessThan1~0_combout\,
	datad => \U4|Selector3~0_combout\,
	combout => \U4|Selector3~1_combout\);

-- Location: LCCOMB_X109_Y18_N18
\U4|Selector1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector1~0_combout\ = (\U4|Selector3~4_combout\) # ((\U4|Selector3~1_combout\ & ((\U4|estado_atual.ESPERA~q\) # (!\U4|process_0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Selector3~4_combout\,
	datab => \U4|estado_atual.ESPERA~q\,
	datac => \U4|Selector3~1_combout\,
	datad => \U4|process_0~0_combout\,
	combout => \U4|Selector1~0_combout\);

-- Location: LCCOMB_X109_Y18_N20
\U4|Selector1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector1~1_combout\ = (\U4|Selector3~5_combout\ & (\U4|Selector3~1_combout\ & ((!\U4|Selector1~0_combout\)))) # (!\U4|Selector3~5_combout\ & ((\U4|estado_atual.ALIMENTAR~q\) # ((\U4|Selector3~1_combout\ & !\U4|Selector1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Selector3~5_combout\,
	datab => \U4|Selector3~1_combout\,
	datac => \U4|estado_atual.ALIMENTAR~q\,
	datad => \U4|Selector1~0_combout\,
	combout => \U4|Selector1~1_combout\);

-- Location: FF_X109_Y18_N21
\U4|estado_atual.ALIMENTAR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|Selector1~1_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|estado_atual.ALIMENTAR~q\);

-- Location: LCCOMB_X110_Y18_N22
\U4|Selector3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~2_combout\ = (\U4|cont_seg\(3) & ((\U4|cont_seg\(2)) # ((\U4|cont_seg\(0) & \U4|cont_seg\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|cont_seg\(0),
	datab => \U4|cont_seg\(3),
	datac => \U4|cont_seg\(2),
	datad => \U4|cont_seg\(1),
	combout => \U4|Selector3~2_combout\);

-- Location: LCCOMB_X110_Y18_N28
\U4|Selector3~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~3_combout\ = (\U4|cont_seg\(5) & (\U4|Selector3~2_combout\ & \U4|cont_seg\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|cont_seg\(5),
	datac => \U4|Selector3~2_combout\,
	datad => \U4|cont_seg\(4),
	combout => \U4|Selector3~3_combout\);

-- Location: LCCOMB_X110_Y18_N30
\U4|cont_seg[3]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[3]~11_combout\ = (\U4|estado_atual.ALIMENTAR~q\ & (((!\U4|LessThan0~1_combout\)))) # (!\U4|estado_atual.ALIMENTAR~q\ & (\U4|estado_atual.BLOQUEIO~q\ & ((!\U4|Selector3~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|estado_atual.BLOQUEIO~q\,
	datab => \U4|estado_atual.ALIMENTAR~q\,
	datac => \U4|LessThan0~1_combout\,
	datad => \U4|Selector3~3_combout\,
	combout => \U4|cont_seg[3]~11_combout\);

-- Location: LCCOMB_X110_Y18_N24
\U4|cont_seg[3]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[3]~10_combout\ = ((!\U4|estado_atual.BLOQUEIO~q\ & (!\U4|estado_atual.ALIMENTAR~q\ & !\U4|LessThan1~0_combout\))) # (!\U1|tick_1sec~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|estado_atual.BLOQUEIO~q\,
	datab => \U4|estado_atual.ALIMENTAR~q\,
	datac => \U1|tick_1sec~q\,
	datad => \U4|LessThan1~0_combout\,
	combout => \U4|cont_seg[3]~10_combout\);

-- Location: LCCOMB_X110_Y18_N8
\U4|cont_seg[3]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|cont_seg[3]~12_combout\ = ((!\U4|cont_seg[3]~11_combout\ & !\U4|cont_seg[3]~10_combout\)) # (!\U4|estado_atual.ESPERA~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|estado_atual.ESPERA~q\,
	datac => \U4|cont_seg[3]~11_combout\,
	datad => \U4|cont_seg[3]~10_combout\,
	combout => \U4|cont_seg[3]~12_combout\);

-- Location: FF_X110_Y18_N11
\U4|cont_seg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|cont_seg[0]~6_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U4|cont_seg[3]~12_combout\,
	ena => \U4|cont_seg[3]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|cont_seg\(0));

-- Location: FF_X110_Y18_N13
\U4|cont_seg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|cont_seg[1]~8_combout\,
	clrn => \KEY[0]~input_o\,
	sclr => \U4|cont_seg[3]~12_combout\,
	ena => \U4|cont_seg[3]~13_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|cont_seg\(1));

-- Location: LCCOMB_X110_Y18_N0
\U4|LessThan0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|LessThan0~0_combout\ = (!\U4|cont_seg\(5) & !\U4|cont_seg\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|cont_seg\(5),
	datad => \U4|cont_seg\(4),
	combout => \U4|LessThan0~0_combout\);

-- Location: LCCOMB_X110_Y18_N2
\U4|LessThan1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|LessThan1~0_combout\ = ((\U4|cont_seg\(1) & (\U4|cont_seg\(3) & \U4|cont_seg\(2)))) # (!\U4|LessThan0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|cont_seg\(1),
	datab => \U4|cont_seg\(3),
	datac => \U4|cont_seg\(2),
	datad => \U4|LessThan0~0_combout\,
	combout => \U4|LessThan1~0_combout\);

-- Location: LCCOMB_X108_Y18_N24
\U4|Selector3~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~6_combout\ = (\U4|estado_atual.HIDRATAR~q\ & (\U4|LessThan1~0_combout\ & \U1|tick_1sec~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|estado_atual.HIDRATAR~q\,
	datac => \U4|LessThan1~0_combout\,
	datad => \U1|tick_1sec~q\,
	combout => \U4|Selector3~6_combout\);

-- Location: LCCOMB_X109_Y18_N24
\U4|Selector3~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~7_combout\ = (\U4|Selector3~5_combout\ & (\U4|Selector3~6_combout\ & ((!\U4|Selector1~0_combout\)))) # (!\U4|Selector3~5_combout\ & ((\U4|estado_atual.BLOQUEIO~q\) # ((\U4|Selector3~6_combout\ & !\U4|Selector1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Selector3~5_combout\,
	datab => \U4|Selector3~6_combout\,
	datac => \U4|estado_atual.BLOQUEIO~q\,
	datad => \U4|Selector1~0_combout\,
	combout => \U4|Selector3~7_combout\);

-- Location: FF_X109_Y18_N25
\U4|estado_atual.BLOQUEIO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|Selector3~7_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|estado_atual.BLOQUEIO~q\);

-- Location: LCCOMB_X110_Y18_N6
\U4|Selector3~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~4_combout\ = (\U4|estado_atual.BLOQUEIO~q\ & (\U1|tick_1sec~q\ & \U4|Selector3~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|estado_atual.BLOQUEIO~q\,
	datab => \U1|tick_1sec~q\,
	datad => \U4|Selector3~3_combout\,
	combout => \U4|Selector3~4_combout\);

-- Location: LCCOMB_X109_Y18_N12
\U4|Selector3~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector3~5_combout\ = (\U4|Selector3~4_combout\) # (((!\U4|estado_atual.ESPERA~q\ & \U4|process_0~0_combout\)) # (!\U4|Selector3~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Selector3~4_combout\,
	datab => \U4|estado_atual.ESPERA~q\,
	datac => \U4|Selector3~1_combout\,
	datad => \U4|process_0~0_combout\,
	combout => \U4|Selector3~5_combout\);

-- Location: LCCOMB_X109_Y18_N14
\U4|Selector2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|Selector2~0_combout\ = (\U4|Selector3~5_combout\ & (\U4|Selector3~0_combout\ & ((!\U4|Selector1~0_combout\)))) # (!\U4|Selector3~5_combout\ & ((\U4|estado_atual.HIDRATAR~q\) # ((\U4|Selector3~0_combout\ & !\U4|Selector1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U4|Selector3~5_combout\,
	datab => \U4|Selector3~0_combout\,
	datac => \U4|estado_atual.HIDRATAR~q\,
	datad => \U4|Selector1~0_combout\,
	combout => \U4|Selector2~0_combout\);

-- Location: FF_X109_Y18_N15
\U4|estado_atual.HIDRATAR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U4|Selector2~0_combout\,
	clrn => \KEY[0]~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U4|estado_atual.HIDRATAR~q\);

-- Location: LCCOMB_X107_Y72_N28
\U4|led_atuadores\ : cycloneive_lcell_comb
-- Equation(s):
-- \U4|led_atuadores~combout\ = (\U4|estado_atual.HIDRATAR~q\) # (\U4|estado_atual.ALIMENTAR~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U4|estado_atual.HIDRATAR~q\,
	datac => \U4|estado_atual.ALIMENTAR~q\,
	combout => \U4|led_atuadores~combout\);

-- Location: LCCOMB_X109_Y17_N26
\D1|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux6~0_combout\ = (\U2|s_h_dez\(1) & (((\U2|s_h_dez\(3))))) # (!\U2|s_h_dez\(1) & (\U2|s_h_dez\(2) $ (((\U2|s_h_dez\(0) & !\U2|s_h_dez\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => \U2|s_h_dez\(1),
	datac => \U2|s_h_dez\(2),
	datad => \U2|s_h_dez\(3),
	combout => \D1|Mux6~0_combout\);

-- Location: LCCOMB_X108_Y17_N30
\D1|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux5~0_combout\ = (\U2|s_h_dez\(3) & ((\U2|s_h_dez\(1)) # ((\U2|s_h_dez\(2))))) # (!\U2|s_h_dez\(3) & (\U2|s_h_dez\(2) & (\U2|s_h_dez\(1) $ (\U2|s_h_dez\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(1),
	datab => \U2|s_h_dez\(3),
	datac => \U2|s_h_dez\(2),
	datad => \U2|s_h_dez\(0),
	combout => \D1|Mux5~0_combout\);

-- Location: LCCOMB_X108_Y18_N20
\D1|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux4~0_combout\ = (\U2|s_h_dez\(2) & (((\U2|s_h_dez\(3))))) # (!\U2|s_h_dez\(2) & (\U2|s_h_dez\(1) & ((\U2|s_h_dez\(3)) # (!\U2|s_h_dez\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => \U2|s_h_dez\(2),
	datac => \U2|s_h_dez\(1),
	datad => \U2|s_h_dez\(3),
	combout => \D1|Mux4~0_combout\);

-- Location: LCCOMB_X108_Y18_N30
\D1|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux3~0_combout\ = (\U2|s_h_dez\(1) & ((\U2|s_h_dez\(3)) # ((\U2|s_h_dez\(0) & \U2|s_h_dez\(2))))) # (!\U2|s_h_dez\(1) & (\U2|s_h_dez\(2) $ (((\U2|s_h_dez\(0) & !\U2|s_h_dez\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => \U2|s_h_dez\(2),
	datac => \U2|s_h_dez\(1),
	datad => \U2|s_h_dez\(3),
	combout => \D1|Mux3~0_combout\);

-- Location: LCCOMB_X109_Y17_N24
\D1|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux2~0_combout\ = (\U2|s_h_dez\(0)) # ((\U2|s_h_dez\(1) & ((\U2|s_h_dez\(3)))) # (!\U2|s_h_dez\(1) & (\U2|s_h_dez\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => \U2|s_h_dez\(1),
	datac => \U2|s_h_dez\(2),
	datad => \U2|s_h_dez\(3),
	combout => \D1|Mux2~0_combout\);

-- Location: LCCOMB_X110_Y17_N0
\D1|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux1~0_combout\ = (\U2|s_h_dez\(0) & ((\U2|s_h_dez\(1)) # (\U2|s_h_dez\(3) $ (!\U2|s_h_dez\(2))))) # (!\U2|s_h_dez\(0) & ((\U2|s_h_dez\(2) & ((\U2|s_h_dez\(3)))) # (!\U2|s_h_dez\(2) & (\U2|s_h_dez\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(1),
	datab => \U2|s_h_dez\(3),
	datac => \U2|s_h_dez\(0),
	datad => \U2|s_h_dez\(2),
	combout => \D1|Mux1~0_combout\);

-- Location: LCCOMB_X108_Y18_N0
\D1|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D1|Mux0~0_combout\ = (\U2|s_h_dez\(2) & (!\U2|s_h_dez\(3) & ((!\U2|s_h_dez\(1)) # (!\U2|s_h_dez\(0))))) # (!\U2|s_h_dez\(2) & ((\U2|s_h_dez\(1) $ (\U2|s_h_dez\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_dez\(0),
	datab => \U2|s_h_dez\(2),
	datac => \U2|s_h_dez\(1),
	datad => \U2|s_h_dez\(3),
	combout => \D1|Mux0~0_combout\);

-- Location: LCCOMB_X107_Y17_N26
\D2|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux6~0_combout\ = (\U2|s_h_uni\(1) & (((\U2|s_h_uni\(3))))) # (!\U2|s_h_uni\(1) & (\U2|s_h_uni\(2) $ (((\U2|s_h_uni\(0) & !\U2|s_h_uni\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(0),
	datab => \U2|s_h_uni\(3),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(1),
	combout => \D2|Mux6~0_combout\);

-- Location: LCCOMB_X107_Y17_N28
\D2|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux5~0_combout\ = (\U2|s_h_uni\(3) & (((\U2|s_h_uni\(2)) # (\U2|s_h_uni\(1))))) # (!\U2|s_h_uni\(3) & (\U2|s_h_uni\(2) & (\U2|s_h_uni\(0) $ (\U2|s_h_uni\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(0),
	datab => \U2|s_h_uni\(3),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(1),
	combout => \D2|Mux5~0_combout\);

-- Location: LCCOMB_X110_Y17_N18
\D2|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux4~0_combout\ = (\U2|s_h_uni\(2) & (((\U2|s_h_uni\(3))))) # (!\U2|s_h_uni\(2) & (\U2|s_h_uni\(1) & ((\U2|s_h_uni\(3)) # (!\U2|s_h_uni\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \D2|Mux4~0_combout\);

-- Location: LCCOMB_X111_Y17_N20
\D2|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux3~0_combout\ = (\U2|s_h_uni\(1) & ((\U2|s_h_uni\(3)) # ((\U2|s_h_uni\(0) & \U2|s_h_uni\(2))))) # (!\U2|s_h_uni\(1) & (\U2|s_h_uni\(2) $ (((\U2|s_h_uni\(0) & !\U2|s_h_uni\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \D2|Mux3~0_combout\);

-- Location: LCCOMB_X110_Y17_N8
\D2|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux2~0_combout\ = (\U2|s_h_uni\(0)) # ((\U2|s_h_uni\(1) & ((\U2|s_h_uni\(3)))) # (!\U2|s_h_uni\(1) & (\U2|s_h_uni\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \D2|Mux2~0_combout\);

-- Location: LCCOMB_X110_Y17_N30
\D2|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux1~0_combout\ = (\U2|s_h_uni\(0) & ((\U2|s_h_uni\(1)) # (\U2|s_h_uni\(2) $ (!\U2|s_h_uni\(3))))) # (!\U2|s_h_uni\(0) & ((\U2|s_h_uni\(2) & ((\U2|s_h_uni\(3)))) # (!\U2|s_h_uni\(2) & (\U2|s_h_uni\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(1),
	datab => \U2|s_h_uni\(0),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(3),
	combout => \D2|Mux1~0_combout\);

-- Location: LCCOMB_X107_Y17_N30
\D2|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D2|Mux0~0_combout\ = (\U2|s_h_uni\(2) & (!\U2|s_h_uni\(3) & ((!\U2|s_h_uni\(1)) # (!\U2|s_h_uni\(0))))) # (!\U2|s_h_uni\(2) & ((\U2|s_h_uni\(3) $ (\U2|s_h_uni\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_h_uni\(0),
	datab => \U2|s_h_uni\(3),
	datac => \U2|s_h_uni\(2),
	datad => \U2|s_h_uni\(1),
	combout => \D2|Mux0~0_combout\);

-- Location: LCCOMB_X110_Y17_N28
\D3|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux6~0_combout\ = (\U2|s_m_dez\(1) & (((\U2|s_m_dez\(3))))) # (!\U2|s_m_dez\(1) & (\U2|s_m_dez\(2) $ (((\U2|s_m_dez\(0) & !\U2|s_m_dez\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(0),
	datac => \U2|s_m_dez\(3),
	datad => \U2|s_m_dez\(1),
	combout => \D3|Mux6~0_combout\);

-- Location: LCCOMB_X109_Y17_N4
\D3|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux5~0_combout\ = (\U2|s_m_dez\(2) & ((\U2|s_m_dez\(3)) # (\U2|s_m_dez\(1) $ (\U2|s_m_dez\(0))))) # (!\U2|s_m_dez\(2) & (\U2|s_m_dez\(1) & ((\U2|s_m_dez\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(1),
	datac => \U2|s_m_dez\(0),
	datad => \U2|s_m_dez\(3),
	combout => \D3|Mux5~0_combout\);

-- Location: LCCOMB_X109_Y17_N30
\D3|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux4~0_combout\ = (\U2|s_m_dez\(2) & (((\U2|s_m_dez\(3))))) # (!\U2|s_m_dez\(2) & (\U2|s_m_dez\(1) & ((\U2|s_m_dez\(3)) # (!\U2|s_m_dez\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(1),
	datac => \U2|s_m_dez\(0),
	datad => \U2|s_m_dez\(3),
	combout => \D3|Mux4~0_combout\);

-- Location: LCCOMB_X109_Y17_N20
\D3|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux3~0_combout\ = (\U2|s_m_dez\(1) & ((\U2|s_m_dez\(3)) # ((\U2|s_m_dez\(2) & \U2|s_m_dez\(0))))) # (!\U2|s_m_dez\(1) & (\U2|s_m_dez\(2) $ (((\U2|s_m_dez\(0) & !\U2|s_m_dez\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(1),
	datac => \U2|s_m_dez\(0),
	datad => \U2|s_m_dez\(3),
	combout => \D3|Mux3~0_combout\);

-- Location: LCCOMB_X109_Y17_N14
\D3|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux2~0_combout\ = (\U2|s_m_dez\(0)) # ((\U2|s_m_dez\(1) & ((\U2|s_m_dez\(3)))) # (!\U2|s_m_dez\(1) & (\U2|s_m_dez\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(1),
	datac => \U2|s_m_dez\(0),
	datad => \U2|s_m_dez\(3),
	combout => \D3|Mux2~0_combout\);

-- Location: LCCOMB_X110_Y17_N26
\D3|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux1~0_combout\ = (\U2|s_m_dez\(2) & ((\U2|s_m_dez\(3)) # ((\U2|s_m_dez\(0) & \U2|s_m_dez\(1))))) # (!\U2|s_m_dez\(2) & ((\U2|s_m_dez\(1)) # ((\U2|s_m_dez\(0) & !\U2|s_m_dez\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110110100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(0),
	datac => \U2|s_m_dez\(3),
	datad => \U2|s_m_dez\(1),
	combout => \D3|Mux1~0_combout\);

-- Location: LCCOMB_X109_Y17_N16
\D3|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D3|Mux0~0_combout\ = (\U2|s_m_dez\(2) & (!\U2|s_m_dez\(3) & ((!\U2|s_m_dez\(0)) # (!\U2|s_m_dez\(1))))) # (!\U2|s_m_dez\(2) & (\U2|s_m_dez\(1) $ (((\U2|s_m_dez\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_dez\(2),
	datab => \U2|s_m_dez\(1),
	datac => \U2|s_m_dez\(0),
	datad => \U2|s_m_dez\(3),
	combout => \D3|Mux0~0_combout\);

-- Location: LCCOMB_X103_Y4_N20
\D4|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux6~0_combout\ = (\U2|s_m_uni\(1) & (((\U2|s_m_uni\(3))))) # (!\U2|s_m_uni\(1) & (\U2|s_m_uni\(2) $ (((\U2|s_m_uni\(0) & !\U2|s_m_uni\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux6~0_combout\);

-- Location: LCCOMB_X103_Y4_N6
\D4|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux5~0_combout\ = (\U2|s_m_uni\(2) & ((\U2|s_m_uni\(3)) # (\U2|s_m_uni\(0) $ (\U2|s_m_uni\(1))))) # (!\U2|s_m_uni\(2) & (((\U2|s_m_uni\(1) & \U2|s_m_uni\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux5~0_combout\);

-- Location: LCCOMB_X103_Y4_N28
\D4|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux4~0_combout\ = (\U2|s_m_uni\(2) & (((\U2|s_m_uni\(3))))) # (!\U2|s_m_uni\(2) & (\U2|s_m_uni\(1) & ((\U2|s_m_uni\(3)) # (!\U2|s_m_uni\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux4~0_combout\);

-- Location: LCCOMB_X103_Y4_N26
\D4|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux3~0_combout\ = (\U2|s_m_uni\(1) & ((\U2|s_m_uni\(3)) # ((\U2|s_m_uni\(2) & \U2|s_m_uni\(0))))) # (!\U2|s_m_uni\(1) & (\U2|s_m_uni\(2) $ (((\U2|s_m_uni\(0) & !\U2|s_m_uni\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux3~0_combout\);

-- Location: LCCOMB_X103_Y4_N24
\D4|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux2~0_combout\ = (\U2|s_m_uni\(0)) # ((\U2|s_m_uni\(1) & ((\U2|s_m_uni\(3)))) # (!\U2|s_m_uni\(1) & (\U2|s_m_uni\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux2~0_combout\);

-- Location: LCCOMB_X103_Y4_N22
\D4|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux1~0_combout\ = (\U2|s_m_uni\(2) & ((\U2|s_m_uni\(3)) # ((\U2|s_m_uni\(0) & \U2|s_m_uni\(1))))) # (!\U2|s_m_uni\(2) & ((\U2|s_m_uni\(1)) # ((\U2|s_m_uni\(0) & !\U2|s_m_uni\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux1~0_combout\);

-- Location: LCCOMB_X103_Y4_N16
\D4|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D4|Mux0~0_combout\ = (\U2|s_m_uni\(2) & (!\U2|s_m_uni\(3) & ((!\U2|s_m_uni\(1)) # (!\U2|s_m_uni\(0))))) # (!\U2|s_m_uni\(2) & ((\U2|s_m_uni\(1) $ (\U2|s_m_uni\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U2|s_m_uni\(2),
	datab => \U2|s_m_uni\(0),
	datac => \U2|s_m_uni\(1),
	datad => \U2|s_m_uni\(3),
	combout => \D4|Mux0~0_combout\);

-- Location: IOIBUF_X115_Y14_N8
\SW[17]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(17),
	o => \SW[17]~input_o\);

-- Location: LCCOMB_X108_Y18_N18
\alarme_visor[12]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[12]~1_combout\ = (\SW[17]~input_o\ & ((!reg_al2(12)))) # (!\SW[17]~input_o\ & (!reg_al1(12)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(12),
	datac => reg_al2(12),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[12]~1_combout\);

-- Location: LCCOMB_X108_Y18_N22
\alarme_visor[15]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[15]~0_combout\ = (\SW[17]~input_o\ & ((!reg_al2(14)))) # (!\SW[17]~input_o\ & (!reg_al1(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(14),
	datac => reg_al2(14),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[15]~0_combout\);

-- Location: LCCOMB_X108_Y17_N4
\alarme_visor[13]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[13]~2_combout\ = (\SW[17]~input_o\ & (!reg_al2(13))) # (!\SW[17]~input_o\ & ((!reg_al1(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(13),
	datab => reg_al1(13),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[13]~2_combout\);

-- Location: LCCOMB_X108_Y17_N26
\D5|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D5|Mux6~0_combout\ = (\alarme_visor[15]~0_combout\) # ((\alarme_visor[12]~1_combout\ & !\alarme_visor[13]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[12]~1_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datad => \alarme_visor[13]~2_combout\,
	combout => \D5|Mux6~0_combout\);

-- Location: LCCOMB_X108_Y17_N8
\D5|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D5|Mux4~0_combout\ = (\alarme_visor[15]~0_combout\) # ((!\alarme_visor[12]~1_combout\ & \alarme_visor[13]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[12]~1_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datad => \alarme_visor[13]~2_combout\,
	combout => \D5|Mux4~0_combout\);

-- Location: LCCOMB_X108_Y18_N8
\D5|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D5|Mux1~0_combout\ = (!\alarme_visor[15]~0_combout\ & ((\SW[17]~input_o\ & ((reg_al2(12)))) # (!\SW[17]~input_o\ & (reg_al1(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al1(12),
	datab => \alarme_visor[15]~0_combout\,
	datac => reg_al2(12),
	datad => \SW[17]~input_o\,
	combout => \D5|Mux1~0_combout\);

-- Location: LCCOMB_X108_Y17_N2
\D5|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \D5|Mux1~1_combout\ = (!\alarme_visor[12]~1_combout\ & (!\alarme_visor[15]~0_combout\ & !\alarme_visor[13]~2_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[12]~1_combout\,
	datac => \alarme_visor[15]~0_combout\,
	datad => \alarme_visor[13]~2_combout\,
	combout => \D5|Mux1~1_combout\);

-- Location: LCCOMB_X108_Y17_N18
\D5|Mux0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \D5|Mux0~4_combout\ = (!\alarme_visor[15]~0_combout\ & ((\SW[17]~input_o\ & (!reg_al2(13))) # (!\SW[17]~input_o\ & ((!reg_al1(13))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(13),
	datab => \alarme_visor[15]~0_combout\,
	datac => reg_al1(13),
	datad => \SW[17]~input_o\,
	combout => \D5|Mux0~4_combout\);

-- Location: LCCOMB_X112_Y17_N28
\alarme_visor[11]~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[11]~6_combout\ = (\SW[17]~input_o\ & ((!reg_al2(11)))) # (!\SW[17]~input_o\ & (!reg_al1(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[17]~input_o\,
	datac => reg_al1(11),
	datad => reg_al2(11),
	combout => \alarme_visor[11]~6_combout\);

-- Location: LCCOMB_X112_Y17_N20
\alarme_visor[10]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[10]~5_combout\ = (\SW[17]~input_o\ & (!reg_al2(10))) # (!\SW[17]~input_o\ & ((!reg_al1(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(10),
	datac => reg_al1(10),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[10]~5_combout\);

-- Location: LCCOMB_X112_Y17_N2
\alarme_visor[8]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[8]~3_combout\ = (\SW[17]~input_o\ & ((!reg_al2(8)))) # (!\SW[17]~input_o\ & (!reg_al1(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[17]~input_o\,
	datab => reg_al1(8),
	datad => reg_al2(8),
	combout => \alarme_visor[8]~3_combout\);

-- Location: LCCOMB_X112_Y17_N14
\alarme_visor[9]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[9]~4_combout\ = (\SW[17]~input_o\ & (!reg_al2(9))) # (!\SW[17]~input_o\ & ((!reg_al1(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[17]~input_o\,
	datab => reg_al2(9),
	datad => reg_al1(9),
	combout => \alarme_visor[9]~4_combout\);

-- Location: LCCOMB_X114_Y17_N4
\D6|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux6~0_combout\ = (\alarme_visor[9]~4_combout\ & (\alarme_visor[11]~6_combout\)) # (!\alarme_visor[9]~4_combout\ & (\alarme_visor[10]~5_combout\ $ (((!\alarme_visor[11]~6_combout\ & \alarme_visor[8]~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux6~0_combout\);

-- Location: LCCOMB_X114_Y17_N30
\D6|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux5~0_combout\ = (\alarme_visor[11]~6_combout\ & ((\alarme_visor[10]~5_combout\) # ((\alarme_visor[9]~4_combout\)))) # (!\alarme_visor[11]~6_combout\ & (\alarme_visor[10]~5_combout\ & (\alarme_visor[8]~3_combout\ $ (\alarme_visor[9]~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux5~0_combout\);

-- Location: LCCOMB_X114_Y17_N0
\D6|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux4~0_combout\ = (\alarme_visor[10]~5_combout\ & (\alarme_visor[11]~6_combout\)) # (!\alarme_visor[10]~5_combout\ & (\alarme_visor[9]~4_combout\ & ((\alarme_visor[11]~6_combout\) # (!\alarme_visor[8]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux4~0_combout\);

-- Location: LCCOMB_X114_Y17_N22
\D6|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux3~0_combout\ = (\alarme_visor[9]~4_combout\ & ((\alarme_visor[11]~6_combout\) # ((\alarme_visor[10]~5_combout\ & \alarme_visor[8]~3_combout\)))) # (!\alarme_visor[9]~4_combout\ & (\alarme_visor[10]~5_combout\ $ (((!\alarme_visor[11]~6_combout\ & 
-- \alarme_visor[8]~3_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux3~0_combout\);

-- Location: LCCOMB_X114_Y17_N12
\D6|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux2~0_combout\ = (\alarme_visor[8]~3_combout\) # ((\alarme_visor[9]~4_combout\ & (\alarme_visor[11]~6_combout\)) # (!\alarme_visor[9]~4_combout\ & ((\alarme_visor[10]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux2~0_combout\);

-- Location: LCCOMB_X114_Y17_N26
\D6|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux1~0_combout\ = (\alarme_visor[10]~5_combout\ & ((\alarme_visor[11]~6_combout\) # ((\alarme_visor[8]~3_combout\ & \alarme_visor[9]~4_combout\)))) # (!\alarme_visor[10]~5_combout\ & ((\alarme_visor[9]~4_combout\) # ((!\alarme_visor[11]~6_combout\ & 
-- \alarme_visor[8]~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux1~0_combout\);

-- Location: LCCOMB_X114_Y17_N8
\D6|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D6|Mux0~0_combout\ = (\alarme_visor[10]~5_combout\ & (!\alarme_visor[11]~6_combout\ & ((!\alarme_visor[9]~4_combout\) # (!\alarme_visor[8]~3_combout\)))) # (!\alarme_visor[10]~5_combout\ & (\alarme_visor[11]~6_combout\ $ 
-- (((\alarme_visor[9]~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[11]~6_combout\,
	datab => \alarme_visor[10]~5_combout\,
	datac => \alarme_visor[8]~3_combout\,
	datad => \alarme_visor[9]~4_combout\,
	combout => \D6|Mux0~0_combout\);

-- Location: LCCOMB_X108_Y18_N6
\alarme_visor[4]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[4]~7_combout\ = (\SW[17]~input_o\ & (!reg_al2(4))) # (!\SW[17]~input_o\ & ((!reg_al1(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \SW[17]~input_o\,
	datac => reg_al2(4),
	datad => reg_al1(4),
	combout => \alarme_visor[4]~7_combout\);

-- Location: LCCOMB_X108_Y18_N28
\alarme_visor[5]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[5]~8_combout\ = (\SW[17]~input_o\ & (!reg_al2(5))) # (!\SW[17]~input_o\ & ((!reg_al1(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_al2(5),
	datac => reg_al1(5),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[5]~8_combout\);

-- Location: LCCOMB_X110_Y17_N12
\alarme_visor[6]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[6]~9_combout\ = (\SW[17]~input_o\ & ((!reg_al2(6)))) # (!\SW[17]~input_o\ & (!reg_al1(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_al1(6),
	datac => reg_al2(6),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[6]~9_combout\);

-- Location: LCCOMB_X114_Y21_N16
\D7|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux6~0_combout\ = (\alarme_visor[5]~8_combout\ & (((\alarme_visor[15]~0_combout\)))) # (!\alarme_visor[5]~8_combout\ & (\alarme_visor[6]~9_combout\ $ (((\alarme_visor[4]~7_combout\ & !\alarme_visor[15]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux6~0_combout\);

-- Location: LCCOMB_X114_Y21_N2
\D7|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux5~0_combout\ = (\alarme_visor[15]~0_combout\ & (((\alarme_visor[5]~8_combout\) # (\alarme_visor[6]~9_combout\)))) # (!\alarme_visor[15]~0_combout\ & (\alarme_visor[6]~9_combout\ & (\alarme_visor[4]~7_combout\ $ (\alarme_visor[5]~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux5~0_combout\);

-- Location: LCCOMB_X114_Y21_N0
\D7|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux4~0_combout\ = (\alarme_visor[6]~9_combout\ & (((\alarme_visor[15]~0_combout\)))) # (!\alarme_visor[6]~9_combout\ & (\alarme_visor[5]~8_combout\ & ((\alarme_visor[15]~0_combout\) # (!\alarme_visor[4]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux4~0_combout\);

-- Location: LCCOMB_X114_Y21_N26
\D7|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux3~0_combout\ = (\alarme_visor[5]~8_combout\ & ((\alarme_visor[15]~0_combout\) # ((\alarme_visor[4]~7_combout\ & \alarme_visor[6]~9_combout\)))) # (!\alarme_visor[5]~8_combout\ & (\alarme_visor[6]~9_combout\ $ (((\alarme_visor[4]~7_combout\ & 
-- !\alarme_visor[15]~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110111000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux3~0_combout\);

-- Location: LCCOMB_X114_Y21_N8
\D7|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux2~0_combout\ = (\alarme_visor[4]~7_combout\) # ((\alarme_visor[5]~8_combout\ & (\alarme_visor[15]~0_combout\)) # (!\alarme_visor[5]~8_combout\ & ((\alarme_visor[6]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux2~0_combout\);

-- Location: LCCOMB_X114_Y21_N10
\D7|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux1~0_combout\ = (\alarme_visor[4]~7_combout\ & ((\alarme_visor[5]~8_combout\) # (\alarme_visor[15]~0_combout\ $ (!\alarme_visor[6]~9_combout\)))) # (!\alarme_visor[4]~7_combout\ & ((\alarme_visor[6]~9_combout\ & (\alarme_visor[15]~0_combout\)) # 
-- (!\alarme_visor[6]~9_combout\ & ((\alarme_visor[5]~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux1~0_combout\);

-- Location: LCCOMB_X114_Y21_N24
\D7|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D7|Mux0~0_combout\ = (\alarme_visor[5]~8_combout\ & (!\alarme_visor[15]~0_combout\ & ((!\alarme_visor[6]~9_combout\) # (!\alarme_visor[4]~7_combout\)))) # (!\alarme_visor[5]~8_combout\ & ((\alarme_visor[15]~0_combout\ $ (\alarme_visor[6]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[4]~7_combout\,
	datab => \alarme_visor[15]~0_combout\,
	datac => \alarme_visor[5]~8_combout\,
	datad => \alarme_visor[6]~9_combout\,
	combout => \D7|Mux0~0_combout\);

-- Location: LCCOMB_X112_Y18_N20
\alarme_visor[3]~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[3]~13_combout\ = (\SW[17]~input_o\ & (!reg_al2(3))) # (!\SW[17]~input_o\ & ((!reg_al1(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(3),
	datac => reg_al1(3),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[3]~13_combout\);

-- Location: LCCOMB_X112_Y18_N10
\alarme_visor[1]~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[1]~11_combout\ = (\SW[17]~input_o\ & (!reg_al2(1))) # (!\SW[17]~input_o\ & ((!reg_al1(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(1),
	datac => reg_al1(1),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[1]~11_combout\);

-- Location: LCCOMB_X112_Y18_N4
\alarme_visor[0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[0]~10_combout\ = (\SW[17]~input_o\ & (!reg_al2(0))) # (!\SW[17]~input_o\ & ((!reg_al1(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => reg_al2(0),
	datac => reg_al1(0),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[0]~10_combout\);

-- Location: LCCOMB_X112_Y18_N28
\alarme_visor[2]~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \alarme_visor[2]~12_combout\ = (\SW[17]~input_o\ & (!reg_al2(2))) # (!\SW[17]~input_o\ & ((!reg_al1(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => reg_al2(2),
	datac => reg_al1(2),
	datad => \SW[17]~input_o\,
	combout => \alarme_visor[2]~12_combout\);

-- Location: LCCOMB_X112_Y18_N6
\D8|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux6~0_combout\ = (\alarme_visor[1]~11_combout\ & (\alarme_visor[3]~13_combout\)) # (!\alarme_visor[1]~11_combout\ & (\alarme_visor[2]~12_combout\ $ (((!\alarme_visor[3]~13_combout\ & \alarme_visor[0]~10_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[1]~11_combout\,
	datac => \alarme_visor[0]~10_combout\,
	datad => \alarme_visor[2]~12_combout\,
	combout => \D8|Mux6~0_combout\);

-- Location: LCCOMB_X111_Y18_N24
\D8|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux5~0_combout\ = (\alarme_visor[3]~13_combout\ & ((\alarme_visor[2]~12_combout\) # ((\alarme_visor[1]~11_combout\)))) # (!\alarme_visor[3]~13_combout\ & (\alarme_visor[2]~12_combout\ & (\alarme_visor[1]~11_combout\ $ (\alarme_visor[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[2]~12_combout\,
	datac => \alarme_visor[1]~11_combout\,
	datad => \alarme_visor[0]~10_combout\,
	combout => \D8|Mux5~0_combout\);

-- Location: LCCOMB_X111_Y18_N18
\D8|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux4~0_combout\ = (\alarme_visor[2]~12_combout\ & (\alarme_visor[3]~13_combout\)) # (!\alarme_visor[2]~12_combout\ & (\alarme_visor[1]~11_combout\ & ((\alarme_visor[3]~13_combout\) # (!\alarme_visor[0]~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[2]~12_combout\,
	datac => \alarme_visor[1]~11_combout\,
	datad => \alarme_visor[0]~10_combout\,
	combout => \D8|Mux4~0_combout\);

-- Location: LCCOMB_X112_Y18_N16
\D8|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux3~0_combout\ = (\alarme_visor[1]~11_combout\ & ((\alarme_visor[3]~13_combout\) # ((\alarme_visor[0]~10_combout\ & \alarme_visor[2]~12_combout\)))) # (!\alarme_visor[1]~11_combout\ & (\alarme_visor[2]~12_combout\ $ (((!\alarme_visor[3]~13_combout\ & 
-- \alarme_visor[0]~10_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101110011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[1]~11_combout\,
	datac => \alarme_visor[0]~10_combout\,
	datad => \alarme_visor[2]~12_combout\,
	combout => \D8|Mux3~0_combout\);

-- Location: LCCOMB_X112_Y18_N18
\D8|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux2~0_combout\ = (\alarme_visor[0]~10_combout\) # ((\alarme_visor[1]~11_combout\ & (\alarme_visor[3]~13_combout\)) # (!\alarme_visor[1]~11_combout\ & ((\alarme_visor[2]~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[1]~11_combout\,
	datac => \alarme_visor[0]~10_combout\,
	datad => \alarme_visor[2]~12_combout\,
	combout => \D8|Mux2~0_combout\);

-- Location: LCCOMB_X112_Y18_N0
\D8|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux1~0_combout\ = (\alarme_visor[0]~10_combout\ & ((\alarme_visor[1]~11_combout\) # (\alarme_visor[3]~13_combout\ $ (!\alarme_visor[2]~12_combout\)))) # (!\alarme_visor[0]~10_combout\ & ((\alarme_visor[2]~12_combout\ & (\alarme_visor[3]~13_combout\)) 
-- # (!\alarme_visor[2]~12_combout\ & ((\alarme_visor[1]~11_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[1]~11_combout\,
	datac => \alarme_visor[0]~10_combout\,
	datad => \alarme_visor[2]~12_combout\,
	combout => \D8|Mux1~0_combout\);

-- Location: LCCOMB_X112_Y18_N14
\D8|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \D8|Mux0~0_combout\ = (\alarme_visor[1]~11_combout\ & (!\alarme_visor[3]~13_combout\ & ((!\alarme_visor[2]~12_combout\) # (!\alarme_visor[0]~10_combout\)))) # (!\alarme_visor[1]~11_combout\ & (\alarme_visor[3]~13_combout\ $ 
-- (((\alarme_visor[2]~12_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \alarme_visor[3]~13_combout\,
	datab => \alarme_visor[1]~11_combout\,
	datac => \alarme_visor[0]~10_combout\,
	datad => \alarme_visor[2]~12_combout\,
	combout => \D8|Mux0~0_combout\);

-- Location: IOIBUF_X115_Y9_N22
\SW[13]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(13),
	o => \SW[13]~input_o\);

-- Location: IOIBUF_X115_Y10_N8
\SW[14]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(14),
	o => \SW[14]~input_o\);

-- Location: IOIBUF_X115_Y6_N15
\SW[15]~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(15),
	o => \SW[15]~input_o\);

ww_LEDR(0) <= \LEDR[0]~output_o\;

ww_LEDR(1) <= \LEDR[1]~output_o\;

ww_LEDG(0) <= \LEDG[0]~output_o\;

ww_LEDG(1) <= \LEDG[1]~output_o\;

ww_LEDG(2) <= \LEDG[2]~output_o\;

ww_LEDG(3) <= \LEDG[3]~output_o\;

ww_LEDG(4) <= \LEDG[4]~output_o\;

ww_LEDG(5) <= \LEDG[5]~output_o\;

ww_LEDG(6) <= \LEDG[6]~output_o\;

ww_LEDG(7) <= \LEDG[7]~output_o\;

ww_LEDG(8) <= \LEDG[8]~output_o\;

ww_HEX7(0) <= \HEX7[0]~output_o\;

ww_HEX7(1) <= \HEX7[1]~output_o\;

ww_HEX7(2) <= \HEX7[2]~output_o\;

ww_HEX7(3) <= \HEX7[3]~output_o\;

ww_HEX7(4) <= \HEX7[4]~output_o\;

ww_HEX7(5) <= \HEX7[5]~output_o\;

ww_HEX7(6) <= \HEX7[6]~output_o\;

ww_HEX6(0) <= \HEX6[0]~output_o\;

ww_HEX6(1) <= \HEX6[1]~output_o\;

ww_HEX6(2) <= \HEX6[2]~output_o\;

ww_HEX6(3) <= \HEX6[3]~output_o\;

ww_HEX6(4) <= \HEX6[4]~output_o\;

ww_HEX6(5) <= \HEX6[5]~output_o\;

ww_HEX6(6) <= \HEX6[6]~output_o\;

ww_HEX5(0) <= \HEX5[0]~output_o\;

ww_HEX5(1) <= \HEX5[1]~output_o\;

ww_HEX5(2) <= \HEX5[2]~output_o\;

ww_HEX5(3) <= \HEX5[3]~output_o\;

ww_HEX5(4) <= \HEX5[4]~output_o\;

ww_HEX5(5) <= \HEX5[5]~output_o\;

ww_HEX5(6) <= \HEX5[6]~output_o\;

ww_HEX4(0) <= \HEX4[0]~output_o\;

ww_HEX4(1) <= \HEX4[1]~output_o\;

ww_HEX4(2) <= \HEX4[2]~output_o\;

ww_HEX4(3) <= \HEX4[3]~output_o\;

ww_HEX4(4) <= \HEX4[4]~output_o\;

ww_HEX4(5) <= \HEX4[5]~output_o\;

ww_HEX4(6) <= \HEX4[6]~output_o\;

ww_HEX3(0) <= \HEX3[0]~output_o\;

ww_HEX3(1) <= \HEX3[1]~output_o\;

ww_HEX3(2) <= \HEX3[2]~output_o\;

ww_HEX3(3) <= \HEX3[3]~output_o\;

ww_HEX3(4) <= \HEX3[4]~output_o\;

ww_HEX3(5) <= \HEX3[5]~output_o\;

ww_HEX3(6) <= \HEX3[6]~output_o\;

ww_HEX2(0) <= \HEX2[0]~output_o\;

ww_HEX2(1) <= \HEX2[1]~output_o\;

ww_HEX2(2) <= \HEX2[2]~output_o\;

ww_HEX2(3) <= \HEX2[3]~output_o\;

ww_HEX2(4) <= \HEX2[4]~output_o\;

ww_HEX2(5) <= \HEX2[5]~output_o\;

ww_HEX2(6) <= \HEX2[6]~output_o\;

ww_HEX1(0) <= \HEX1[0]~output_o\;

ww_HEX1(1) <= \HEX1[1]~output_o\;

ww_HEX1(2) <= \HEX1[2]~output_o\;

ww_HEX1(3) <= \HEX1[3]~output_o\;

ww_HEX1(4) <= \HEX1[4]~output_o\;

ww_HEX1(5) <= \HEX1[5]~output_o\;

ww_HEX1(6) <= \HEX1[6]~output_o\;

ww_HEX0(0) <= \HEX0[0]~output_o\;

ww_HEX0(1) <= \HEX0[1]~output_o\;

ww_HEX0(2) <= \HEX0[2]~output_o\;

ww_HEX0(3) <= \HEX0[3]~output_o\;

ww_HEX0(4) <= \HEX0[4]~output_o\;

ww_HEX0(5) <= \HEX0[5]~output_o\;

ww_HEX0(6) <= \HEX0[6]~output_o\;
END structure;


