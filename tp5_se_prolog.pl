/* ================================
        TP5 - SYSTEME EXPERT PROLOG
   ================================ */

:- dynamic reponse/2.

/* -------------------------------
   PARTIE 1 : Symptomes statiques
   ------------------------------- */

symptome(fievre).
symptome(toux).
symptome(mal_gorge).
symptome(fatigue).
symptome(courbatures).
symptome(mal_tete).
symptome(eternuements).
symptome(nez_qui_coule).

/* -------------------------------
   Symptomes des maladies
   (utilises pour l'explication)
   ------------------------------- */

symptomes_maladie(grippe,
    [fievre, courbatures, fatigue, toux]).

symptomes_maladie(angine,
    [fievre, mal_gorge]).

symptomes_maladie(covid,
    [fievre, toux, fatigue]).

symptomes_maladie(allergie,
    [eternuements, nez_qui_coule]).

/* ---------------------------------------------------
   PARTIE 2 : Acquisition des symptomes utilisateur
   --------------------------------------------------- */

% Poser une question
demander(Symptome) :-
    write("Avez-vous "), write(Symptome), write(" ? (o/n) : "),
    read(Reponse),
    assert(reponse(Symptome, Reponse)).

% Verifier/memoriser un symptome
a_symptome(S) :-
    reponse(S, o), !.          % deja repondu oui

a_symptome(S) :-
    reponse(S, n), !, fail.    % deja repondu non

a_symptome(S) :-
    \+ reponse(S,_),           % pas encore pose
    demander(S),
    reponse(S, o).             % vrai si reponse oui

/* -------------------------------
   Regles des maladies interactives
   ------------------------------- */

maladie_interactive(grippe) :-
    a_symptome(fievre),
    a_symptome(courbatures),
    a_symptome(fatigue),
    a_symptome(toux).

maladie_interactive(angine) :-
    a_symptome(fievre),
    a_symptome(mal_gorge).

maladie_interactive(covid) :-
    a_symptome(fievre),
    a_symptome(toux),
    a_symptome(fatigue).

maladie_interactive(allergie) :-
    a_symptome(eternuements),
    a_symptome(nez_qui_coule).

/* -------------------------------
   Trouver toutes les maladies
   ------------------------------- */

trouver_maladies(Liste) :-
    findall(M, maladie_interactive(M), Liste).

/* -------------------------------
   PARTIE 3 : Explications
   ------------------------------- */

expliquer(Maladie) :-
    symptomes_maladie(Maladie, Liste),
    write("   Car vous avez confirme :"), nl,
    afficher_symptomes_confirmes(Liste).

afficher_symptomes_confirmes([]).
afficher_symptomes_confirmes([S|R]) :-
    ( reponse(S, o) ->
        write("     - "), write(S), nl
    ; true ),
    afficher_symptomes_confirmes(R).

/* -------------------------------
   Affichage du resultat final
   ------------------------------- */

afficher_resultats([]) :-
    write("Aucune maladie detecte."), nl.

afficher_resultats([M|R]) :-
    write("Vous pourriez avoir : "), write(M), nl,
    expliquer(M),
    nl,
    afficher_resultats(R).

/* -------------------------------
   Point d'entree principal
   ------------------------------- */

expert :-
    retractall(reponse(_,_)),
    trouver_maladies(Liste),
    afficher_resultats(Liste).

