% -*- coding: utf-8 -*-
:- encoding(utf8).

/*
    Файл tests.pl
    Запуск в SWI-Prolog:
    ?- [family].
    ?- [tests].
    ?- run_tests.

    Ниже приведены unit-тесты и список ручных запросов
    с ожидаемыми результатами для демонстрации работы программы.
*/

:- begin_tests(genealogy).
:- [family].

test(mat) :-
    mat(anna, maria).

test(otec) :-
    otec(ivan, alexey).

test(dedushka) :-
    dedushka(ivan, dmitry).

test(babushka) :-
    babushka(elena, anton).

test(brat) :-
    brat(sergey, olga).

test(sestra) :-
    sestra(maria, alexey).

test(dyadya) :-
    dyadya(alexey, dmitry).

test(tetya) :-
    tetya(olga, natalya).

test(predok) :-
    predok(ivan, egor).

test(potomok) :-
    potomok(sofia, anna).

test(dvoyurodnyy_brat) :-
    dvoyurodnyy_brat(dmitry, irina).

test(troyurodnaya_sestra) :-
    troyurodnaya_sestra(sofia, egor).

test(children_of_ivan, set(X == [alexey, maria])) :-
    roditel(ivan, X).

:- end_tests(genealogy).

/*
    Примеры ручных запросов с ожидаемыми результатами:

    1) ?- mat(anna, maria).
       true.

    2) ?- otec(ivan, alexey).
       true.

    3) ?- dedushka(ivan, dmitry).
       true.

    4) ?- babushka(elena, anton).
       true.

    5) ?- brat(sergey, olga).
       true.

    6) ?- sestra(maria, alexey).
       true.

    7) ?- dyadya(alexey, dmitry).
       true.

    8) ?- tetya(olga, natalya).
       true.

    9) ?- predok(ivan, egor).
       true.

    10) ?- potomok(sofia, anna).
        true.

    11) ?- dvoyurodnyy_brat(dmitry, irina).
        true.

    12) ?- troyurodnaya_sestra(sofia, egor).
        true.

    13) ?- roditel(ivan, X).
        X = maria ;
        X = alexey.
*/
