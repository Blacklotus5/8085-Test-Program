// ADD TWO NUMBERS TO APPROACHES

// 1 SIZE 22 BYTES
        MVI C, 00H  ; INITIALIZE CARRY TO 0
        LDA 2000H   ; FIRST IN a
        MOV B,A     : MOV A -> B FOR ADDING DIRECTLY
        LDA 2001H   ; SECOND NUMBER IN A
        ADD B
        JNC SKIP    
        INR C
SKIP :  STA 2002H   : STORE THE SUM IN NEXT ADDR
        MOV A,C
        STA 2003H   : ADD CARRY IN 4TH ADDR
        HLT

// 2 APPROACH - 17 BYTES(BETTER) - THIS CAN BE MADE A STANDARD FUNCTION
        MVI C, 00H  ; INITIALIZE CARRY TO 0
        LXI H, 2000H  ; FIRST ADDR IN HL PAIR
        MOV A,M ;
        INX H ; HL = 2001H
        ADD M;
        JNC SKIP
        INR C

SKIP :  INX H
        MOV M,A
        INX H
        MOV M,C
        HLT
        
// BLOCK TRANSFER(COPY PASTE)

// 1
          LXI B,2000h;
          LXI D, 3000h;
          MVI L, 0AH; LOAD 10 INTO CNT L
BACK :    LDAX B;
          STAX D;
          INX B;
          INX D;
          DCR L;
          JNZ BACK;
          HLT
          
// INVERTED BLOCK TRANSFER(COPY PASTE)  

          LXI B,2000h;
          LXI D, 3009h;
          MVI L, 0AH; LOAD 10 INTO CNT L
BACK :    LDAX B;
          STAX D;
          INX B;
          DCX D;
          DCR L;
          JNZ BACK;
          HLT

// BLOCK EXCHANGE
          LXI B, 2000h;
          LXI D, 3000h;
          MVI L,0AH;
BACK :    LDAX B;
          MOV H, A; NOT LXI?
          LDAX D
          STAX B;   NOT MVI
          MOV A, H;
          STAX D
        
          INX B;
          DCX D;
          DCR L;
          JNZ BACK;
          HLT

// 2
        LXI B, 2000h;
        LXI D, 3000h;
        MVI L,0A
        LDAX B
        LXI H, A
        LDAX D
        MVI B,A
        STAX H
        MVI D,A
      
        INX B;
        DCX D;
        DCR L;
        JNZ BACK;
        HLT
        

