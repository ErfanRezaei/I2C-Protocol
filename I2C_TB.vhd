
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity I2C_withoutfor_TB is
end I2C_withoutfor_TB;

architecture TestBench of I2C_withoutfor_TB is
component I2C_withoutfor is 
    PORT (
            clk         : in    STD_LOGIC;
            O_SCL       : out   STD_LOGIC;
            IO_SDA      : inout STD_LOGIC;
            I_Slave_Add : in    STD_LOGIC_VECTOR(7 downto 0);
            I_Reg_Add   : in    STD_LOGIC_VECTOR(7 downto 0);
            I_Data      : in    STD_LOGIC_VECTOR(7 downto 0);
            Master_EN     : in    STD_LOGIC;
            O_Data      : out   STD_LOGIC_VECTOR(7 downto 0);
            I_Slave_Memory : in STD_LOGIC_VECTOR(7 downto 0);
            Test : out integer range 0 to 500 := 0;
            Test2 : out integer range 0 to 500 := 0
        );
end component ;
signal clk : STD_LOGIC;
signal I_Slave_Add : STD_LOGIC_VECTOR(7 downto 0);
signal I_Reg_Add : STD_LOGIC_VECTOR(7 downto 0);
signal I_Data : STD_LOGIC_VECTOR(7 downto 0);
signal Master_EN : STD_LOGIC;
signal Io_SDA : STD_LOGIC;		   
signal O_SCL : STD_LOGIC;
signal O_Data : STD_LOGIC_VECTOR(7 downto 0);
signal I_Slave_Memory :  STD_LOGIC_VECTOR(7 downto 0);
signal Test : integer range 0 to 500 ;
signal Test2 : integer range 0 to 500 ;
constant clk_period : time := 1 ns;

begin
    UUT : I2C_withoutfor PORT MAP(clk => clk, O_SCL => O_SCL,
     Io_SDA => Io_SDA, I_Slave_Add => I_Slave_Add,
      I_Reg_Add => I_Reg_Add, I_Data => I_Data,
       Master_EN => Master_EN, O_Data => O_Data , I_Slave_Memory => I_Slave_Memory, Test => Test,Test2 => Test2);
       
    clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
   
   	SimulationProcess : process
    begin    
        I_Data <= "10100110" ;
        I_Reg_Add <= "11011011";
        I_Slave_Add <= "11110111"; 
        I_Slave_Memory <= "01010111";
        Master_EN <= '1';
        wait for 500ns;
        wait;
    end process;


end TestBench;
