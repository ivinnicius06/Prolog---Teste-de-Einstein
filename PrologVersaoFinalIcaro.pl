%%      ////////////////     PROLOG TABELA DE LÓGICA        \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
%% Icaro Vinnicius UC23102651 \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
%% 28/03/2026                 \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
%% INICIANDO                   \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
%% \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
start :-                                                                
    tabela(Lista),
    imprime_tabela(Lista),
    fail.

start :- write('~~~~~~~~~~ Busca finalizada ~~~~~~~~~~'), nl.

%% //////////////////////      DESENHANDO A TABELA        \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
tabela([
    (Nome_1 , Mochila_1 , Mes_1 , Jogo_1 , Materia_1 , Suco_1),           
    (Nome_2 , Mochila_2 , Mes_2 , Jogo_2 , Materia_2 , Suco_2),
    (Nome_3 , Mochila_3 , Mes_3 , Jogo_3 , Materia_3 , Suco_3),
    (Nome_4 , Mochila_4 , Mes_4 , Jogo_4 , Materia_4 , Suco_4),
    (Nome_5 , Mochila_5 , Mes_5 , Jogo_5 , Materia_5 , Suco_5)
    ]):-

    %% ////////////////      VALORES QUE EU CONHEÇO         \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
    Suco_3 = morango,
    Nome_5 = lenin,
    Nome_1 = otavio,
    Jogo_3 = forca,
    Suco_1 = limao,

    %% /////////////       DOMÍNIOS COM RESTRIÇÕES INTERCALADOS       \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\
    %%/////////////         NOME           E          MOCHILA          \\\\\\\\\\\\\\\\\\\\\\\\\\\\\

    nome(Nome_1), nome(Nome_2), nome(Nome_3), nome(Nome_4), nome(Nome_5),
    alldifferent([Nome_1, Nome_2, Nome_3, Nome_4, Nome_5]),

    mochila(Mochila_1), mochila(Mochila_2), mochila(Mochila_3), mochila(Mochila_4), mochila(Mochila_5),
    alldifferent([Mochila_1, Mochila_2, Mochila_3, Mochila_4, Mochila_5]),


%% mochila branca está à esquerda de will

    ( (Mochila_1 = branca, Nome_2 = will) ;
      (Mochila_2 = branca, Nome_3 = will) ;
      (Mochila_3 = branca, Nome_4 = will) ;
      (Mochila_4 = branca, Nome_5 = will) ),
 
 %%/////////////     NOME        ,       MOCHILA    +         MÊS          \\\\\\\\\\\\\\\\\\\\\\\          

    mes(Mes_1), mes(Mes_2), mes(Mes_3), mes(Mes_4), mes(Mes_5),
    alldifferent([Mes_1, Mes_2, Mes_3, Mes_4, Mes_5]),

%% Mochila azul nasceu em janeiro

    ( (Mochila_1 = azul, Mes_1 = janeiro) ;
      (Mochila_2 = azul, Mes_2 = janeiro) ;
      (Mochila_3 = azul, Mes_3 = janeiro) ;
      (Mochila_4 = azul, Mes_4 = janeiro) ;
      (Mochila_5 = azul, Mes_5 = janeiro) ),

%% Mochila azul <--------- de quem nasceu em maio

    ( (Mochila_1 = azul, (Mes_2 = maio ; Mes_3 = maio ; Mes_4 = maio ; Mes_5 = maio)) ;
      (Mochila_2 = azul, (Mes_3 = maio ; Mes_4 = maio ; Mes_5 = maio)) ;
      (Mochila_3 = azul, (Mes_4 = maio ; Mes_5 = maio)) ;
      (Mochila_4 = azul, Mes_5 = maio) ),

%% O menino que nasceu em janeiro tá ao lado do setembro

    ( (Mes_1 = janeiro, Mes_2 = setembro) ;
      (Mes_2 = janeiro, (Mes_1 = setembro ; Mes_3 = setembro)) ;
      (Mes_3 = janeiro, (Mes_2 = setembro ; Mes_4 = setembro)) ;
      (Mes_4 = janeiro, (Mes_3 = setembro ; Mes_5 = setembro)) ;
      (Mes_5 = janeiro, Mes_4 = setembro) ),

 
 %%/////////////   NOME     ,       MOCHILA  ,         MÊS   ,    JOGO      \\\\\\\\\\\\\\\\\\\\\\\ 

    jogo(Jogo_1), jogo(Jogo_2), jogo(Jogo_3), jogo(Jogo_4), jogo(Jogo_5),
    alldifferent([Jogo_1, Jogo_2, Jogo_3, Jogo_4, Jogo_5]),

%% Will ta ao lado do menino que gosta de prob de lógica

    ( (Jogo_1 = logica, Nome_2 = will) ;
      (Jogo_2 = logica, (Nome_1 = will ; Nome_3 = will)) ;
      (Jogo_3 = logica, (Nome_2 = will ; Nome_4 = will)) ;
      (Jogo_4 = logica, (Nome_3 = will ; Nome_5 = will)) ;
      (Jogo_5 = logica, Nome_4 = will) ),

%% Nasceu em setembro ta ao lado do cubo vermelho

    ( (Mes_1 = setembro, Jogo_2 = cubo_vermelho) ;
      (Mes_2 = setembro, (Jogo_1 = cubo_vermelho ; Jogo_3 = cubo_vermelho)) ;
      (Mes_3 = setembro, (Jogo_2 = cubo_vermelho ; Jogo_4 = cubo_vermelho)) ;
      (Mes_4 = setembro, (Jogo_3 = cubo_vermelho ; Jogo_5 = cubo_vermelho)) ;
      (Mes_5 = setembro, Jogo_4 = cubo_vermelho) ),

%% Quem gosta de prob de logica ta ao lado do mochila amarela

    ( (Jogo_1 = logica, Mochila_2 = amarela) ;
      (Jogo_2 = logica, (Mochila_1 = amarela ; Mochila_3 = amarela)) ;
      (Jogo_3 = logica, (Mochila_2 = amarela ; Mochila_4 = amarela)) ;
      (Jogo_4 = logica, (Mochila_3 = amarela ; Mochila_5 = amarela)) ;
      (Jogo_5 = logica, Mochila_4 = amarela) ),

%% Jogo da forca ta ao lado do mochila vermelha

    ( (Jogo_1 = forca, Mochila_2 = vermelha) ;
      (Jogo_2 = forca, (Mochila_1 = vermelha ; Mochila_3 = vermelha)) ;
      (Jogo_3 = forca, (Mochila_2 = vermelha ; Mochila_4 = vermelha)) ;
      (Jogo_4 = forca, (Mochila_3 = vermelha ; Mochila_5 = vermelha)) ;
      (Jogo_5 = forca, Mochila_4 = vermelha) ),

%% Quem gosta de jogo da forca ta ao lado de quem gosta 3+

    ( (Jogo_1 = forca, Jogo_2 = tresmais) ;
      (Jogo_2 = forca, (Jogo_1 = tresmais ; Jogo_3 = tresmais)) ;
      (Jogo_3 = forca, (Jogo_2 = tresmais ; Jogo_4 = tresmais)) ;
      (Jogo_4 = forca, (Jogo_3 = tresmais ; Jogo_5 = tresmais)) ;
      (Jogo_5 = forca, Jogo_4 = tresmais) ),

 %%/////////    NOME     ,    MOCHILA  ,       MÊS   ,    JOGO  , SUCO      \\\\\\\\\\\\\\\\\\\\\\\\ 

    suco(Suco_1), suco(Suco_2), suco(Suco_3), suco(Suco_4), suco(Suco_5),
    alldifferent([Suco_1, Suco_2, Suco_3, Suco_4, Suco_5]),

%% Quem nasceu em setembro ta do lado de quem gosta de suco de laranja

    ( (Mes_1 = setembro, Suco_2 = laranja) ;
      (Mes_2 = setembro, (Suco_1 = laranja ; Suco_3 = laranja)) ;
      (Mes_3 = setembro, (Suco_2 = laranja ; Suco_4 = laranja)) ;
      (Mes_4 = setembro, (Suco_3 = laranja ; Suco_5 = laranja)) ;
      (Mes_5 = setembro, Suco_4 = laranja) ),

%% Quem gosta de suco de uva gosta de prob de logica

    ( (Suco_1 = uva, Jogo_1 = logica) ;
      (Suco_2 = uva, Jogo_2 = logica) ;
      (Suco_3 = uva, Jogo_3 = logica) ;
      (Suco_4 = uva, Jogo_4 = logica) ;
      (Suco_5 = uva, Jogo_5 = logica) ),

 %% Quem gosta de suco de uva tá em algum lugar à direita do garoto da mochila azul

    ( (Suco_2 = uva, Mochila_1 = azul) ;
      (Suco_3 = uva, (Mochila_2 = azul ; Mochila_1 = azul)) ;
      (Suco_4 = uva, (Mochila_3 = azul ; Mochila_2 = azul ; Mochila_1 = azul)) ;
      (Suco_5 = uva, (Mochila_4 = azul ; Mochila_3 = azul ; Mochila_2 = azul ; Mochila_1 = azul)) ),

 %%////////    NOME     ,    MOCHILA  ,       MÊS   ,    JOGO  , SUCO  , MATERIA    \\\\\\\\\\\\\\\\\\\\\\\ 

    materia(Materia_1), materia(Materia_2), materia(Materia_3), materia(Materia_4), materia(Materia_5),
    alldifferent([Materia_1, Materia_2, Materia_3, Materia_4, Materia_5]),

%% Quem gosta de biologia gosta de suco de morango

    ( (Materia_1 = biologia, Suco_1 = morango) ;
      (Materia_2 = biologia, Suco_2 = morango) ;
      (Materia_3 = biologia, Suco_3 = morango) ;
      (Materia_4 = biologia, Suco_4 = morango) ;
      (Materia_5 = biologia, Suco_5 = morango) ),

%% Quem gosta do suco de uva ta exatamente a esquerda do portugues

    ( (Suco_1 = uva, Materia_2 = portugues) ;
      (Suco_2 = uva, Materia_3 = portugues) ;
      (Suco_3 = uva, Materia_4 = portugues) ;
      (Suco_4 = uva, Materia_5 = portugues) ),

%% Quem gosta de matematica nasceu em dezembro

    ( (Materia_1 = matematica, Mes_1 = dezembro) ;
      (Materia_2 = matematica, Mes_2 = dezembro) ;
      (Materia_3 = matematica, Mes_3 = dezembro) ;
      (Materia_4 = matematica, Mes_4 = dezembro) ;
      (Materia_5 = matematica, Mes_5 = dezembro) ),

%% Gosta de matematica tbm gosta de suco de maracuja

    ( (Materia_1 = matematica, Suco_1 = maracuja) ;
      (Materia_2 = matematica, Suco_2 = maracuja) ;
      (Materia_3 = matematica, Suco_3 = maracuja) ;
      (Materia_4 = matematica, Suco_4 = maracuja) ;
      (Materia_5 = matematica, Suco_5 = maracuja) ),

%Joao gosta de historia

                      %((Materia_1 == historia, Nome_1 == joao); posicao um é de otavio
                      ((Materia_2 == historia, Nome_2 == joao);
                      (Materia_3 == historia, Nome_3 == joao);
                      (Materia_4 == historia, Nome_4 == joao);
                      (Materia_5 == historia, Nome_5 == joao)).


%%  ///////////////////////////////////       Fatos    \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\

mochila(amarela). mochila(azul). mochila(branca). mochila(verde). mochila(vermelha).
nome(denis). nome(joao). nome(lenin). nome(otavio). nome(will).
mes(agosto). mes(dezembro). mes(janeiro). mes(maio). mes(setembro).
jogo(caca_palavras). jogo(cubo_vermelho). jogo(forca). jogo(logica). jogo(tresmais).
materia(biologia). materia(geografia). materia(historia). materia(matematica). materia(portugues).
suco(laranja). suco(limao). suco(maracuja). suco(morango). suco(uva).

%% Lógica de restrição
alldifferent([]).
alldifferent([H|T]) :- \+ member(H, T), alldifferent(T).

%% Lógica de impressão
imprime_tabela([]) :- nl, write('~~~~~~~Essa e sua tabela~~~~~~~~~~'), nl.%%quando lista for vazia encerra \\
imprime_tabela([H|T]) :-
    write(H), nl,
    imprime_tabela(T).