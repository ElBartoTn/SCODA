clear
set talk off
nbm=0
nbj=0
dt=ctod(space(8))
@0,0 say 'donnez une date' get dt 
read
@1,0 say 'donnez le nombre de jour … ajouter' get nbj pict '@z 99'
read
dt=dt+nbj
@2,0 say 'la nouvelle date est:'
@2,22 say dt
@3,0 say 'donnez le nombre de mois … ajouter' get nbm pict '@z 99'
read
dtt=dtoc(dt)
mm=substr(dtt,4,2)
mm=val(mm)+nbm
mm=str(mm)
mm=substr(mm,9,2)
dtt=stuff(dtt,4,2,mm)
dt=ctod(dtt)
@4,0 say 'la nouvelle date est:'
@4,22 say dt
