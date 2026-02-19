%verificando
verifica_simples(M,A1,A2):-
    ligacaosimples(M,A1,A2).
verifica_simples(M,A1,A2):-
    ligacaosimples(M,A2,A1).

verifica_dupla(M,A1,A2):-
    ligacaodupla(M,A1,A2).
verifica_dupla(M,A1,A2):-
    ligacaodupla(M,A2,A1).


%atomos                 
atomo(m1,c1,carbono).
atomo(m1,o1,oxigenio).
atomo(m1,o2,oxigenio).
atomo(m1,h1,hidrogenio).
atomo(m1,a1,aleatorio).

%ligacoes simples
ligacaosimples(m1,a,c).
ligacaosimples(m1,c1,o2).
ligacaosimples(m1,o2,h1).