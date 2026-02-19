ligacaosimples(Mol, A1, A2) :- 
    ligados_simples(Mol, A1, A2);
    ligados_simples(Mol, A2, A1).

ligacaodupla(Mol, A1, A2) :-
    ligados_dupla(Mol, A1, A2);
    ligados_dupla(Mol, A2, A1).

ligacaotripla(Mol, A1, A2) :-
    ligados_tripla(Mol, A1, A2);
    ligados_tripla(Mol, A2, A1).


% Definindo os grupos funcionais

% Um halogênio em ligação simples com um carbono
haleto(Mol) :-
    atomo(Mol, A, E), member(E, [bromo, cloro, fluor, iodo]), % Checo se o átomo E declarado é um membro da lista que eu informei
    atomo(Mol, C, carbono),
    ligacaosimples(Mol, A, C).

% Um oxigênio em ligação simples com um hidrogênio e ligado com um carbono
alcool(Mol) :-
    atomo(Mol, O, oxigenio),
    atomo(Mol, C, carbono),
    atomo(Mol, H, hidrogenio),
    ligacaosimples(Mol, O, C),
    ligacaosimples(Mol, O, H).

% Um nitrogênio ligado em um carbono e dois hidrogênios
amina_primaria(Mol) :-
    atomo(Mol, N, nitrogenio),
    findall(C, (ligacaosimples(Mol, N, C), atomo(Mol, C, carbono)), Carbonos), % Encontra todas as ligações com C e inclui na lista
    findall(H, (ligacaosimples(Mol, N, H), atomo(Mol, H, hidrogenio)), Hidrogenios), % Encontra todas as ligações com H e inclui na lista
    length(Carbonos, 1), % Conta quantos elementos tem na lista formada
    length(Hidrogenios, 2). % Conta quantos elementos tem na lista formada

% Um nitrogênio ligado em dois carbonos e um hidrogênio
amina_secundaria(Mol) :-
    atomo(Mol, N, nitrogenio),
    findall(C, (ligacaosimples(Mol, N, C), atomo(Mol, C, carbono)), Carbonos),
    findall(H, (ligacaosimples(Mol, N, H), atomo(Mol, H, hidrogenio)), Hidrogenios),
    length(Carbonos, 2),
    length(Hidrogenios, 1).

% Um nitrogênio ligado em três carbonos
amina_terciaria(Mol) :-
    atomo(Mol, N, nitrogenio),
    findall(C, (ligacaosimples(Mol, N, C), atomo(Mol, C, carbono)), Carbonos),
    length(Carbonos, 3).
   
% Generalização de amina
amina(Mol) :-
    amina_primaria(Mol); 
    amina_secundaria(Mol); 
    amina_terciaria(Mol).

% Um carbono ligado com outros dois carbonos e em ligação dupla com um oxigênio 
carbonila_secundaria(Mol) :-
    atomo(Mol, O, oxigenio),
    atomo(Mol, C, carbono),
    ligacaodupla(Mol, C, O),
    findall(Cs, (ligacaosimples(Mol, C, Cs), atomo(Mol, Cs, carbono)), Carbonos),
    length(Carbonos, 2).

% Um carbono ligado com outro carbono, um hidrogênio e ligação dupla com um oxigênio
carbonila_primaria(Mol) :-
    atomo(Mol, O, oxigenio),
    atomo(Mol, C1, carbono),
    atomo(Mol, C2, carbono),
    C1 \= C2, % Informo que um carbono é diferente do outro para confirmar que as ligações não estão sendo feitas no mesmo carbono
    atomo(Mol, H, hidrogenio),
    ligacaodupla(Mol, C2, O),
    ligacaosimples(Mol, C2, C1),
    ligacaosimples(Mol, C2, H).

% Um carbono com ligação dupla com um oxigênio e ligação simples com outro oxigênio (este ligado simples a um hidrogênio)
carboxila(Mol) :-
    atomo(Mol, C, carbono),
    atomo(Mol, O1, oxigenio),
    atomo(Mol, O2, oxigenio),
    O1 \= O2,
    atomo(Mol, H, hidrogenio),
    ligacaodupla(Mol, C, O1),
    ligacaosimples(Mol, C, O2),
    ligacaosimples(Mol, O2, H).

% Grupos funcionais por prioridade

grupo_principal(Mol, acido_carboxilico, oico) :-
    carboxila(Mol).

grupo_principal(Mol, aldeido, al) :-
    \+ carboxila(Mol), % Me certifico de que o programa não vai me dar várias respostas
    carbonila_primaria(Mol).

