start :-
    write('Hi, This is the "Name Game".'), nl,
    write('You will be given a set of English letters in which you will add, delete or move to create your name.'), nl,
    menu([a, b, c]).

menu(L) :-
    nl,
    write('Choose from the following:'), nl,
    write('1- Display the current set of letters'), nl,
    write('2- Add a letter'), nl,
    write('3- Add a letter at the top'), nl,
    write('4- Add a letter at the bottom'), nl,
    write('5- Delete a letter'), nl,
    write('6- Delete all letters'), nl,
    write('7- Exit'), nl,
    write('Enter your choice....'), nl,
    read(C),
    run(C, L).

run(1, L) :- write(L), nl, menu(L).
run(2, L) :- read(X), read(P), ins(X, P, L, N), menu(N).
run(3, L) :- read(X), menu([X|L]).
run(4, L) :- read(X), append(L, [X], N), menu(N).
run(5, L) :- read(X), (select(X, L, N) -> menu(N) ; write('Not found.'), nl, menu(L)).
run(6, _) :- menu([]).
run(7, _) :- write('Goodbye!'), nl.
run(_, L) :- write('Invalid choice.'), nl, menu(L).

ins(X, 1, L, [X|L]) :- !.
ins(X, _, [], [X]) :- !.
ins(X, P, [H|T], [H|R]) :- P1 is P - 1, ins(X, P1, T, R).
