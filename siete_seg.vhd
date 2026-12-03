-- =================================================
-- CONVERTIDOR BINARIO A 7 SEGMENTOS (0-F)
-- FPGA: Tang Nano 1K - GW1NZ-LV1QN48C6/I5
-- GOWIN FPGA Designer - VHDL
-- Tutorial 2: display de 7 segmentos
-- =================================================
-- Display: 5161AS (CATODO COMUN).
--   Los pines comunes (3 y 8) van a GND y cada
--   segmento se enciende con '1' (activo en alto).
--
-- Entrada: UN solo numero de 4 bits A(3 downto 0).
--   Son los mismos 4 interruptores del sumador,
--   todos en el header DERECHO:
--   A(0) = 19, A(1) = 20, A(2) = 34, A(3) = 35.
--   A(0) es el bit menos significativo.
--   El display muestra 0,1,2,...,9,A,b,C,d,E,F.
--
-- Salida: SEG(6)=a, SEG(5)=b, SEG(4)=c, SEG(3)=d,
--   SEG(2)=e, SEG(1)=f, SEG(0)=g
--   Pines FPGA, todos en el header IZQUIERDO:
--   a=15, b=16, c=17, d=18, e=22, f=23, g=24.
--   Cada segmento lleva su resistencia de 220 ohm en serie.
--
-- Sin reloj: es pura logica combinacional, como el sumador.
-- =================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bin2seg is
    Port (
        A   : in  STD_LOGIC_VECTOR(3 downto 0);
        SEG : out STD_LOGIC_VECTOR(6 downto 0)
    );
end bin2seg;

architecture Behavioral of bin2seg is
begin
    process(A)
    begin
        case A is
            when "0000" => SEG <= "1111110"; -- 0
            when "0001" => SEG <= "0110000"; -- 1
            when "0010" => SEG <= "1101101"; -- 2
            when "0011" => SEG <= "1111001"; -- 3
            when "0100" => SEG <= "0110011"; -- 4
            when "0101" => SEG <= "1011011"; -- 5
            when "0110" => SEG <= "1011111"; -- 6
            when "0111" => SEG <= "1110000"; -- 7
            when "1000" => SEG <= "1111111"; -- 8
            when "1001" => SEG <= "1111011"; -- 9
            when "1010" => SEG <= "1110111"; -- A
            when "1011" => SEG <= "0011111"; -- b
            when "1100" => SEG <= "1001110"; -- C
            when "1101" => SEG <= "0111101"; -- d
            when "1110" => SEG <= "1001111"; -- E
            when "1111" => SEG <= "1000111"; -- F
            when others => SEG <= "0000000"; -- apagado
        end case;
    end process;
end Behavioral;
