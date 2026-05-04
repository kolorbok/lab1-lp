% -*- coding: utf-8 -*-
:- encoding(utf8).

/*
    Лабораторная работа №1
    Тема: генеалогические отношения и рекурсивный вывод
    Студент: Байбуров Альберт, группа Б24-507

    Файл family.pl содержит:
    - факты о персонах;
    - базовые предикаты;
    - производные отношения;
    - рекурсивные предикаты предок/2 и потомок/2;
    - сложные отношения двоюродный_брат/2 и троюродная_сестра/2.

    Дерево вымышленное, состоит из 4 поколений и 20 персон.
*/

% ------------------------------------------------------------
% БАЗОВЫЕ ФАКТЫ: пол
% ------------------------------------------------------------

muzhchina(ivan).
muzhchina(petr).
muzhchina(alexey).
muzhchina(sergey).
muzhchina(nikolay).
muzhchina(viktor).
muzhchina(dmitry).
muzhchina(anton).
muzhchina(oleg).
muzhchina(roman).
muzhchina(egor).
muzhchina(kirill).

zhenshchina(anna).
zhenshchina(elena).
zhenshchina(maria).
zhenshchina(olga).
zhenshchina(svetlana).
zhenshchina(larisa).
zhenshchina(irina).
zhenshchina(natalya).
zhenshchina(vera).
zhenshchina(yana).
zhenshchina(sofia).
zhenshchina(polina).

% ------------------------------------------------------------
% БАЗОВЫЕ ФАКТЫ: родитель(Родитель, Ребёнок)
% ------------------------------------------------------------

% Поколение 1 -> поколение 2
roditel(ivan, maria).
roditel(anna, maria).
roditel(ivan, alexey).
roditel(anna, alexey).

roditel(petr, olga).
roditel(elena, olga).
roditel(petr, sergey).
roditel(elena, sergey).

% Поколение 2 -> поколение 3
roditel(maria, dmitry).
roditel(nikolay, dmitry).

roditel(alexey, irina).
roditel(svetlana, irina).

roditel(olga, anton).
roditel(viktor, anton).

roditel(sergey, natalya).
roditel(larisa, natalya).

% Поколение 3 -> поколение 4
roditel(dmitry, egor).
roditel(vera, egor).

roditel(irina, sofia).
roditel(oleg, sofia).

roditel(anton, kirill).
roditel(yana, kirill).

roditel(natalya, polina).
roditel(roman, polina).

% ------------------------------------------------------------
% ПРОСТЫЕ ПРОИЗВОДНЫЕ ПРЕДИКАТЫ
% ------------------------------------------------------------

% mat(M, C) - M является матерью C.
mat(M, C) :-
    roditel(M, C),
    zhenshchina(M).

% otec(F, C) - F является отцом C.
otec(F, C) :-
    roditel(F, C),
    muzhchina(F).

% rodnye(X, Y) - X и Y родные брат/сестра, то есть имеют общих отца и мать.
rodnye(X, Y) :-
    otec(F, X),
    otec(F, Y),
    mat(M, X),
    mat(M, Y),
    X \= Y.

% dedushka(G, C) - G является дедушкой C.
dedushka(G, C) :-
    muzhchina(G),
    roditel(G, P),
    roditel(P, C).

% babushka(G, C) - G является бабушкой C.
babushka(G, C) :-
    zhenshchina(G),
    roditel(G, P),
    roditel(P, C).

% brat(B, X) - B является братом X.
brat(B, X) :-
    muzhchina(B),
    rodnye(B, X).

% sestra(S, X) - S является сестрой X.
sestra(S, X) :-
    zhenshchina(S),
    rodnye(S, X).

% dyadya(U, X) - U является дядей X.
dyadya(U, X) :-
    muzhchina(U),
    roditel(P, X),
    rodnye(U, P).

% tetya(A, X) - A является тётей X.
tetya(A, X) :-
    zhenshchina(A),
    roditel(P, X),
    rodnye(A, P).

% ------------------------------------------------------------
% РЕКУРСИВНЫЕ ПРЕДИКАТЫ
% ------------------------------------------------------------

% predok(A, X) - A является предком X.
predok(A, X) :-
    roditel(A, X).
predok(A, X) :-
    roditel(P, X),
    predok(A, P).

% potomok(D, A) - D является потомком A.
potomok(D, A) :-
    predok(A, D).

% ------------------------------------------------------------
% СЛОЖНЫЕ РОДСТВЕННЫЕ ОТНОШЕНИЯ
% ------------------------------------------------------------

% dvoyurodnye(X, Y) - X и Y двоюродные родственники:
% один из родителей X является родным братом/сестрой одного из родителей Y.
dvoyurodnye(X, Y) :-
    roditel(PX, X),
    roditel(PY, Y),
    rodnye(PX, PY),
    X \= Y.

% dvoyurodnyy_brat(X, Y) - X является двоюродным братом Y.
dvoyurodnyy_brat(X, Y) :-
    muzhchina(X),
    dvoyurodnye(X, Y).

% troyurodnaya_sestra(X, Y) - X является троюродной сестрой Y.
% Реализация: родители X и Y являются двоюродными родственниками.
troyurodnaya_sestra(X, Y) :-
    zhenshchina(X),
    roditel(PX, X),
    roditel(PY, Y),
    dvoyurodnye(PX, PY),
    X \= Y.
