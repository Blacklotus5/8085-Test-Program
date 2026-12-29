// Add series of numbers
back :    mvi c,0ah
          lxi h,2000h
          mvi a,00h
          mvi b,00h
          add m
          jnc skip
          inr b
skip :    inx h
          dcr c
          jnz back
          mov m,a
          inx h
          mov m,b
          hlt
          
// Find highest number
back :    mvi c,0ah
          lxi h,2000h
          mvi a,00h
          mvi b,00h
          mvi d,00h
          add m
          inx h
          dcr c
          sub m
          jc skip
          
% other method has function cmp
back :    mvi c,0ah
          lxi h,2000h
          mvi a,00h
back :    cmp m; A-m
          jnc skip
          mov a,m
          inx h
          dcr c
          jnz back
          mov m,a
          hlt
// Find max min

// find no. even odd
back :    mvi c,0ah
          lxi h,2000h
          mvi b,00h
          mvi d,00h
          mvi a,00h
back :    mov a,m
          rrc
          jc odd
          inr d
          jmp skip
odd :     inr b
skip :    inx h
          dcr c
          jnz back
          mov m,d
          inx h
          mov m,b
          hlt

// to find positive and negative numbers
can use RLC instead of RRC

// find no. of 1
          lda a,2000h
          mvi c,08h
          mvi b,00h
back :    rrc
          jnc one
          inr b
one :     dcr c
          jnz back
          sta 2001h
          hlt
          
           
