******debut fin bon de livraison******
   @6,0 clear
   @7,1 say 'T O T A L  G E N E R A L:'
   @7,27 say gpttg pict '@z 999999,999'
   @9,0 to 18,79 double
   store .t. to trbl2
   do while trbl2
      @ 10,3 say 'Remise:' get grem pict '@Z 99.99'
      @ 10,16 say '%'
      read
      rep=' '
      @23,0 say '[C] = Corriger [Q] = Quitter autre touche = Valider:' get rep
      read
      @23,0
      rep=upper(rep)
      if rep='C'
         loop
       else
        if rep='Q'
           term=1
           return
         endif
      endif
      @ 10,11 say grem pict '@z 99.99'
      if grem=0.00
         @10,20 get gmrem pict '@z 999999'
         read
         else
            gmrem = gpttg*grem/100
      endif
      @10,20 say gmrem pict '@z 999,999'
      gpnt=gpttg-gmrem
      gpnt=gpnt+tva1+tva2
      if gpnt < 50000
         gtrn=gpnt/10000
         gtrn=int(gtrn)
         grst= mod (gpnt,10000)
         gftm=gtrn*100
         if grst > 0
            gftm=gftm+100
         endif
       else
         gtrn=gpnt/50000
         gtrn=int(gtrn)
         grst=mod(gpnt,50000)
         gftm=gtrn*150
         if grst > 0
            gftm=gftm+150
         endif
      endif
      gpnt=gpnt+gftm
      @ 11,03 say 'Tva17%:'
      @ 11,20 say 'Tva29%:'
      @ 11,11 say tva1 pict '@z 999,999'
      @ 11,28 say tva2 pict '@z 999,999'
      @ 12,03 say 'Timbres:'
      @ 12,11 say gftm pict '@z 999,999'
      @ 13,03 say 'Net a payer:'
      @ 13,16 say  gpnt pict '@z 999999,999'
      store .t. to cnpy
      do while  cnpy 
         @ 14,3  say 'Mode de Payement:' get gmpy
         @ 15,3  say 'Pris par:        ' get pris
         read
         @ 23,0 
         exit
      enddo
exit
enddo
return
******fin fin de bon de livraison******

