*********************************
*      consultation/client      *
*     des factures impay‚es     *
*   nom du programme confimp    *  
*        date 22/10/1988        *
*********************************
ctltb='ABCDEFGHKLMNPQRSTWXYZ'
select a
use msfcli index msfcli
select b
use ffact index fnfact,fdfact,fcfact
select c
use vers index vers1,vers2,vers3
totr = 0
store .t. to trait
do while trait
   reste=0
   do color with "F"
   clear
   term=0
     store .t. to confimp
     select b
     store .t. to entete
     do while confimp
        do while entete
	   store .f. to entete
	   do color with "F"
           clear
	   @5,0 to 23,79 double
	   do color with "I"
	   @ 1,22 say ' CONSULTATION DES FACTURES IMPAYEES '
	   do color with "J"
           @ 7,1 to 7,78
           @ 6,10 to 22,10
           @ 6,19 to 22,19
           @ 6,31 to 22,31
           @ 6,43 to 22,43
	   @ 6,67 to 22,67
	   do color with "B"
           @ 6,2 say 'Numero'
           @ 6,13 say 'Date'
           @ 6,22 say 'Montant'
           @ 6,35 say 'Avoir'
           @ 6,48 say 'NOM  DU CLIENT '
           @ 6,69 say 'R E S T E'
        enddo entete
           l=7
        do while .not. eof()
         if mtntf-mtavr-mtdpf > 0
           wnom = nmclf
           term=0
           l=l+1
           if l > 22
              rep =' '
	      @ 24,0 say 'Tapez Une touche  pour continuer Sinon (F) ' get rep
              read
              rep=upper(rep)
              if rep='F'
                 close data
                 return
              endif
              term=1
              exit
	   endif
	   do color with "J"
           @l,1 say numbf
           @l,11 say datef
           @l,20 say mtntf pict '@z 999 999,999'
           @l,32 say mtavr pict '@z 999 999,999'
           @l,44 say subs(wnom,1,21)
       *    if mtavc > 0
       *       @l,44 say 'Py sur Avance:'
       *       @l,58 say mtavc pict '@z 99999,999'
       *    endif
           rstf=mtntf-mtavr-mtdpf
*           wnom = nmclf
           select c
           set order to 3
           seek b->numbf
           if .not. eof()
              store .t. to trvers
              if b->mtavc > 0
                 l=l+1
              endif
           else
              store .f. to trvers
           endif
           do while trvers
*              @l,44 say subs(wnom,1,21)
*              @l,44 say 'Bv:'
*              @l,47 say numvers pict '@z 999999'
*              do case
*                 case natpaye=4
*                   @l,54 say 'chq:'
*                 case natpaye=5
*                   @l,54 say 'vir:'
*                 case natpaye=6
*                   @l,54 say 'eff:'
*                 case natpaye=8
*                   @l,54 say 'esp:'
*              endcase
*              @l,58 say mntvers pict '@z 99999,999'
*              skip
*              if eof() .or. numfact <> b->numbf
*                 exit
*              endif
*              l=l+1
              if l > 22
		 rep =' '
		 do color with "J"
		 @ 24,0 say 'Tapez Une touche pour continuer' get rep
		 read
		 do color with "F"
                 clear
		 @5,0 to 23,79 double
		 do color with "I"
		 @ 1,22 say ' CONSULTATION DES FACTURES IMPAYEES '
		 do color with "J"
                 @ 7,1 to 7,78
                 @ 6,10 to 22,10
                 @ 6,19 to 22,19
                 @ 6,31 to 22,31
                 @ 6,43 to 22,43
		 @ 6,67 to 22,67
		 do color with "B"
                 @ 6,2 say 'Numero'
                 @ 6,13 say 'Date'
                 @ 6,22 say 'Montant'
                 @ 6,35 say 'Avoir'
                 @ 6,48 say 'P A Y E M E N T'
                 @ 6,69 say 'R E S T E'
                 l=7
           endif
*              loop
               exit
	   enddo trvers
	   do color with "J"
           @l,68 say rstf pict '@z 999 999,999'
	    totr = totr + rstf
           @24,64 say totr pict '@z 999 999 999,999'
         endif
           select b
           skip
*           wnom = nmclf
        enddo .not. eof()
           if term=1
              store .t. to entete
              loop
           else
              rep=' '
              @24,0 say 'Fin des Factures impay‚es Taper une touche' get rep
              read
              store .f. to confimp
           endif
      close data
      return
     enddo confimp
  enddo traite

***

