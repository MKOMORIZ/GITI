000100 IDENTIFICATION DIVISION.                                         
000200 PROGRAM-ID.    TPROG01.                                          
000300 AUTHOR.        BENCHMARK ISPW TRAINING.                          
000400 DATE-WRITTEN.  JANUARY 24TH, 1996.                               
000500 DATE-COMPILED.                                                   
000600                                                                  
MAURO ********************************************************          
MAURO *   GIT TEST FT02                                                 
MAURO ********************************************************          
000900* THIS PROGRAM IS A TRAINING PROGRAM                              
001000*      WITH A LINK TO TSUBR01                                     
001100*                                                                 
001200*      AND COPYLIBS   TCPYA01   (HEADER)                          
001300*                     TCPYB01   (LINK AREA)                       
001400* ======================================================          
001500*  ISPW (TM)                                                      
001600*  (C) COPYRIGHT 1996, 2004  BENCHMARK TECHNOLOGIES LTD.          
001700*  THIS PRODUCT CONTAINS PROPRIETARY MATERIAL, AND MAY            
001800*  NOT BE DIVULGED OR COPIED WITHOUT THE EXPLICIT                 
001900*  PERMISSION OF BENCHMARK TECHNOLOGIES LTD.                      
002000* ======================================================          
002100*                   MODIFICATION  LOG                             
002200*                                                                 
002300*  DD/MM/YY  PROGRAMMER  CHANGES                                  
002400*  ********  **********  *******                                  
002500*  96/01/24  ISPW        NEW PROGRAM                              
002600* ======================================================          
002700 ENVIRONMENT DIVISION.                                            
002800 CONFIGURATION SECTION.                                           
002900 SOURCE-COMPUTER. IBM-370.                                        
003000 OBJECT-COMPUTER. IBM-370.                                        
003100                                                                  
003200 INPUT-OUTPUT SECTION.                                            
003300 FILE-CONTROL.                                                    
003400                                                                  
003500*****************************************************             
003600*  FILES USED:                                                    
003700*   INPUT   JUST SOME DUMMY DATA TO READ IN                       
003800*   OUTPUT  A COPY OF THE DUMMY DATA WRITTEN OUT                  
003900*****************************************************             
004000     SELECT INFILE  ASSIGN UT-S-INPUT                             
004100       ORGANIZATION IS SEQUENTIAL                                 
004200       ACCESS IS SEQUENTIAL.                                      
004300                                                                  
004400     SELECT OUTFILE ASSIGN UT-S-OUTPUT                            
004500       ORGANIZATION IS SEQUENTIAL                                 
004600       ACCESS IS SEQUENTIAL.                                      
004700                                                                  
004800 DATA DIVISION.                                                   
004900                                                                  
005000 FILE SECTION.                                                    
005100                                                                  
005200 FD  INFILE                                                       
005300     LABEL RECORDS OMITTED                                        
005400     BLOCK CONTAINS 0 RECORDS                                     
005500     RECORDING MODE IS F                                          
005600     DATA RECORD IS INPUT-REC.                                    
005700                                                                  
005800 01  INPUT-REC         PIC X(80).                                 
005900                                                                  
006000 FD  OUTFILE                                                      
006100     LABEL RECORDS OMITTED                                        
006200     BLOCK CONTAINS 0 RECORDS                                     
006300     RECORDING MODE IS F                                          
006400     DATA RECORD IS OUTPUT-REC.                                   
006500                                                                  
006600 01  OUTPUT-REC.                                                  
006700     05  CC                PIC X(1).                              
006800     05  OUTPUT-LINE       PIC X(132).                            
006900                                                                  
007000                                                                  
007100 WORKING-STORAGE SECTION.                                         
007200****************************************************              
007300****    THE DATA AREA COPYBOOK                                    
007400****************************************************              
007500 COPY TCPYA01.                                                    
007600                                                                  
007700                                                                  
007800                                                                  
007900****************************************************              
008000**** A COPY MEMBER FOR THE LINKAGE AREA PARAMETERS                
008100****************************************************              
008200 COPY TCPYB01 .                                                   
008300                                                                  
008400 PROCEDURE DIVISION.                                              
008500                                                                  
008600 00000-MAIN-PROCEDURE.                                            
008700                                                                  
008800     OPEN OUTPUT OUTFILE.                                         
008900     MOVE 'R' TO ACTION-FLAG.                                     
009000     CALL 'TSUBR01' USING PASS-ME-AROUND.                         
009100                                                                  
009200     IF NOT INFILE-EOF THEN                                       
009300        MOVE TEXT-PORTION TO MESSANGER                            
009400                                                                  
009500     MOVE SPACES TO CC.                                           
009600     MOVE STAR-LINE-1 TO OUTPUT-REC.                              
009700     WRITE OUTPUT-REC.                                            
009800     WRITE OUTPUT-REC.                                            
009900     WRITE OUTPUT-REC.                                            
010000                                                                  
010100     MOVE SPACES TO BODY-TEXT.                                    
010200     MOVE BODY-LINE TO OUTPUT-REC.                                
010300     WRITE OUTPUT-REC.                                            
010400                                                                  
010500     MOVE FLASH-LINE TO OUTPUT-REC.                               
010600     WRITE OUTPUT-REC.                                            
010700     WRITE OUTPUT-REC.                                            
010800     WRITE OUTPUT-REC.                                            
010900                                                                  
011000     MOVE SPACES TO BODY-TEXT.                                    
011100     MOVE BODY-LINE TO OUTPUT-REC.                                
011200     WRITE OUTPUT-REC.                                            
011300     WRITE OUTPUT-REC.                                            
011400                                                                  
011500     MOVE MESSAGE-LINE TO BODY-TEXT.                              
011600     MOVE BODY-LINE TO OUTPUT-REC.                                
011700     WRITE OUTPUT-REC.                                            
011800                                                                  
011900     MOVE SPACES TO BODY-TEXT.                                    
012000     MOVE BODY-LINE TO OUTPUT-REC.                                
012100     WRITE OUTPUT-REC.                                            
012200                                                                  
012300     PERFORM GET-MESSAGE THRU GET-MESSAGE-X                       
012400        UNTIL INFILE-EOF.                                         
012500                                                                  
012600     MOVE SPACES TO BODY-TEXT.                                    
012700     MOVE BODY-LINE TO OUTPUT-REC.                                
012800     WRITE OUTPUT-REC.                                            
012900     WRITE OUTPUT-REC.                                            
013000                                                                  
013100     MOVE STAR-LINE-1 TO OUTPUT-REC.                              
013200     WRITE OUTPUT-REC.                                            
013300     WRITE OUTPUT-REC.                                            
013400     WRITE OUTPUT-REC.                                            
013500                                                                  
013600* CLOSE THE INPUT FILE                                            
013700     MOVE 'C' TO ACTION-FLAG.                                     
013800     CALL 'TSUBR01' USING PASS-ME-AROUND.                         
013900                                                                  
014000     CLOSE OUTFILE.                                               
014100     GOBACK.                                                      
014200                                                                  
014300 GET-MESSAGE.                                                     
014400        MOVE 'R' TO ACTION-FLAG.                                  
014500        CALL 'TSUBR01' USING PASS-ME-AROUND.                      
014600           IF NOT INFILE-EOF THEN                                 
014700             MOVE TEXT-PORTION TO BODY-TEXT                       
014800             MOVE BODY-LINE TO OUTPUT-REC                         
014900             WRITE OUTPUT-REC.                                    
015000 GET-MESSAGE-X.                                                   
           EXIT.                                                        