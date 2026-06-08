********
      page=page+1
      @1,70 say 'Page:'
      @1,77 say page pict '@z 999'
      @2,27 say 'ETAT DES FACTURES IMPAYEES'
      @3,1  say 'SCODA  COMMERCE DE GROS       '
      @3,66 say 'Date:'
      @3,72 say date()
      @5,0 say replicate('-',80)
      @6,0 say '!'
      @6,1 say 'Ref. Cli.'
      @6,10 say '!'
      @6,34 say 'Nom ou (Raison Sociale)'
      @6,79 say '!'
      @7,0  say '!'
      @7,1 say repl('-',78)
      @7,79 say '!'
      @8,0  say '!'
      @8,2 say 'Numero'
      @8,10 say '!'
      @8,13 say 'Date'
      @8,19 say '!'
      @8,22 say 'Montant'
      @8,31 say '!'
      @8,35 say 'Avoir'
      @8,43 say '!'
      @8,48 say 'P A Y E M E N T'
      @8,67 say '!'
      @8,69 say 'R E S T E'
      @8,79 say '!'
      @9,0  say repl('-',80)
      l=10
******
**
