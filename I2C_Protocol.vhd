library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity I2C_withoutfor is
    PORT (
            clk            : in    STD_LOGIC;
            O_SCL          : out   STD_LOGIC;
            IO_SDA         : inout STD_LOGIC;
            I_Slave_Add    : in    STD_LOGIC_VECTOR(7 downto 0);
            I_Reg_Add      : in    STD_LOGIC_VECTOR(7 downto 0);
            I_Data         : in    STD_LOGIC_VECTOR(7 downto 0);
            Master_EN      : in    STD_LOGIC;
            O_Data         : out   STD_LOGIC_VECTOR(7 downto 0) ;
            I_Slave_Memory : in    STD_LOGIC_VECTOR(7 downto 0);
            Test : out integer range 0 to 500 := 0;
            Test2 : out integer range 0 to 500 := 0 
            
        );
end I2C_withoutfor;

architecture Behavioral of I2C_withoutfor is
signal State           : Natural range 0 to 500 := 0 ;
signal S_Slave_Add     : STD_LOGIC_VECTOR(7 downto 0):= (others => '0');
signal S_Reg_Add       : STD_LOGIC_VECTOR(7 downto 0):= (others => '0');
signal S_Data          : STD_LOGIC_VECTOR(7 downto 0):= (others => '0');
signal RW              : STD_LOGIC;
--signal a_count         : integer range 0 to 499 := 0 ;
begin
    process(clk)
    begin
        if (rising_edge(clk))then
        --if  a_count = 499 then 
            --a_count <= 0;
            case State is
                when 0 =>
                    if Master_EN = '0' then
                        O_Data <= "00000000";
                        O_SCL  <= '1';
                        IO_SDA <= '1';
                        State  <= 0 ;
                    elsif Master_EN = '1' then
                        S_Slave_Add <= I_Slave_Add ;
                        S_Reg_Add <= I_Reg_Add ;
                        S_Data <= I_Data ;
                        State <= State + 1 ;
                   end if ;
------------------------------------------------------------ Start condition
                when 1 =>
                    IO_SDA <= '0';
                    State <= State + 1 ;
                when 2 => 
                    O_SCL <= '0';
                    State <= State + 1 ;
                    
------------------------------------------------------------ Slave Address

                when 3 =>
                    IO_SDA <= S_Slave_Add(7);
                    State <= State + 1 ;
                when 4 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                     
                when 5 =>
                    O_SCL <= '0';
                    State <= State + 1 ;
                    
                when 6 =>
                    IO_SDA <= S_Slave_Add(6);
                    State <= State + 1 ;
                    
                when 7 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 8 =>
                    O_SCL <= '0';
                    State <= State + 1 ;
                when 9 =>
                    IO_SDA <= S_Slave_Add(5);
                    State <= State + 1 ;
                    
                when 10 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                    Test <= 1;
                when 11 =>
                    O_SCL <= '0';
                    State <= State + 1 ;
                    Test <= 1;
                when 12 =>
                    IO_SDA <= S_Slave_Add(4);
                    State <= State + 1 ;
                when 13 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                    
                when 14 =>
                    O_SCL <= '0';
                    State <= State + 1 ;
                when 15 =>
                    IO_SDA <= S_Slave_Add(3);
                    State <= State + 1 ;
                    
                when 16 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 17 =>
                    O_SCL <= '0';
                    State <= State + 1 ;
                    Test <= 1;
                when 18 =>
                    IO_SDA <= S_Slave_Add(2);
                    State <= State + 1 ;
                when 19 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 20 =>
                    O_SCL <= '0';
                    State <= State + 1 ;
                when 21 =>
                    IO_SDA <= S_Slave_Add(1);
                    State <= State + 1 ;
                when 22 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 23 =>
                    O_SCL <= '0';
                    State <= State + 1 ;  
                when 24 => --(define RW bit)
                    IO_SDA <= S_Slave_Add(0);
                    if S_Slave_Add(0) = '1' then
                        RW <= '1';
                        State <= State + 1 ;
                    elsif S_Slave_Add(0) = '0' then
                        RW <= '0';
                        State <= State + 1 ;
                    end if ;
                when 25 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 26 => 
                    O_SCL <= '0'; ------------IO_SDA <= 'Z';
                    --IO_SDA <= 'Z';
                    State <= State + 1 ;
                when 27 =>
                    IO_SDA <= '0';
                    if IO_SDA = '0' then --ACK
                        State <= State + 1 ;
                    elsif IO_SDA = '1' then --NAK
                        if S_Slave_Add /= I_Slave_Add then --curept 
                            State <= 0;
                        elsif S_Slave_Add = I_Slave_Add then --slave is busy
                            State <= 26;
                        end if ;
                    end if ;
                    
------------------------------------------------------------ Reg Address

                when 28 =>
                    IO_SDA <= S_Reg_Add(7);
                    State <= State + 1 ;
                when 29 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 30 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 31 =>
                    IO_SDA <= S_Reg_Add(6);
                    State <= State + 1 ;
                when 32 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 33 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 34 =>
                    IO_SDA <= S_Reg_Add(5);
                    State <= State + 1 ;
                when 35 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 36 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 37 =>
                    IO_SDA <= S_Reg_Add(4);
                    State <= State + 1 ;
                when 38 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 39 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 40 =>
                    IO_SDA <= S_Reg_Add(3);
                    State <= State + 1 ;
                when 41 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 42 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 43 =>
                    IO_SDA <= S_Reg_Add(2);
                    State <= State + 1 ;
                when 44 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 45 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 46 =>
                    IO_SDA <= S_Reg_Add(1);
                    State <= State + 1 ;
                when 47 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 48 =>
                    O_SCL <= '0';
                    State <= State + 1;
                when 49 =>
                    IO_SDA <= S_Reg_Add(0);
                    State <= State + 1 ;
                when 50 =>
                    O_SCL <= '1' ;
                    State <= State + 1 ;
                when 51 =>
                    O_SCL <= '0' ;------------------IO_SDA <= 'Z';
                    --IO_SDA <= 'Z';
                    State <= State + 1 ;
                when 52 =>
                    IO_SDA <= '0';
                    if IO_SDA = '0' then --ACK
                        State <= 53 ;
                    elsif IO_SDA = '1' then --NAK (Reg Address currept)
                        State <= 53 ;
                    end if;
                when 53 =>
                       if RW = '1' then 
                            State <= 54 ;
                       elsif RW = '0' then
                            State <= 81 ;
                       end if;
------------------------------------------------------------ Data
--------------------------------------------------------------(R)

                            when 54 => --(R)
                                Test2 <= 1;
                                O_SCL <= '1';
                                State <= 55 ;
                            when 55 =>
                                IO_SDA <= I_Slave_Memory(7) ;
                                O_Data(7) <= IO_SDA ;
                                State <= 56 ;
                            when 56 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 57 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 58 =>
                                IO_SDA <= I_Slave_Memory(6) ;
                                O_Data(6) <= IO_SDA ;
                                State <= State + 1 ;
                            when 59 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 60 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 61 =>
                                IO_SDA <= I_Slave_Memory(5) ;
                                O_Data(5) <= IO_SDA ;
                                State <= State + 1 ;
                            when 62 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 63 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 64 =>
                                IO_SDA <= I_Slave_Memory(4) ;
                                O_Data(4) <= IO_SDA ;
                                State <= State + 1 ;
                            when 65 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 66 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 67 =>
                                IO_SDA <= I_Slave_Memory(3) ;
                                O_Data(3) <= IO_SDA ;
                                State <= State + 1 ;
                            when 68 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 69 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 70 =>
                                IO_SDA <= I_Slave_Memory(2) ;
                                O_Data(2) <= IO_SDA ;
                                State <= State + 1 ;
                            when 71 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 72 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 73 =>
                                IO_SDA <= I_Slave_Memory(1) ;
                                O_Data(1) <= IO_SDA ;
                                State <= State + 1 ;
                            when 74 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 75 => 
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 76 =>
                                IO_SDA <= I_Slave_Memory(0) ;
                                O_Data(0) <= IO_SDA ;
                                State <= State + 1 ;
                            when 77 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 78 => --Ack Master to Slave 
                                IO_SDA <= '0';
                                State <= State + 1 ;
                            when 79 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 80 =>
                                O_SCL <= '0';
                                State <= 108 ;
--------------------------------------------------------------(W)                                 
                            when 81 =>
                                IO_SDA <= S_Data(7);
                                State <= State + 1 ;
                            when 82 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 83 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 84 =>
                                IO_SDA <= S_Data(6);
                                State <= State + 1 ;
                            when 85 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 86 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 87 =>
                                IO_SDA <= S_Data(5);
                                State <= State + 1 ;
                            when 88 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 89 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 90 =>
                                IO_SDA <= S_Data(4);
                                State <= State + 1 ;
                            when 91 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 92 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 93 =>
                                IO_SDA <= S_Data(3);
                                State <= State + 1 ;
                            when 94 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 95 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 96 =>
                                IO_SDA <= S_Data(2);
                                State <= State + 1 ;
                            when 97 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 98 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 99 =>
                                IO_SDA <= S_Data(1);
                                State <= State + 1 ;
                            when 100 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 101 =>
                                O_SCL <= '0';
                                State <= State + 1 ;
                            when 102 =>
                                IO_SDA <= S_Data(0);
                                State <= State + 1 ;
                            when 103 =>
                                O_SCL <= '1';
                                State <= State + 1 ;
                            when 104 =>
                                O_SCL <= '0';
                                --IO_SDA <= 'Z';
                                State <= State + 1 ;
                            when 105 => --(ACK Slave to Master)
                                IO_SDA <= '0';
                                if IO_SDA = '0' then
                                    State <= State + 1 ;
                                elsif IO_SDA = '1' then --(currepted data)
                                    State <= state + 1;
                                end if;
                                
------------------------------------------------------------ stop condition     
   
                when 106 =>
                    O_SCL <= '1';
                    State <= State + 1 ;
                when 107 =>
                    IO_SDA <= '1';------------when others =>
                when others =>
                    Report "Erorr";   
            end case;
        --else 
           --a_count <= a_count + 1;
       -- end if;         
        end if;         
    end process;                
       
end Behavioral;
