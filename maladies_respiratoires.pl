%% ============================================================================
%% connaissances/maladies_respiratoires.pl
%% Base de connaissances : affections respiratoires — GROUPE 3
%% Projet : système expert d'aide au diagnostic médical (outil pédagogique)
%% ============================================================================
%%
%% Prédicat fourni : regle/5
%%
%%   regle(IdRegle, Hypothese, Antecedents, Score, Source).
%%
%%   IdRegle      Atome unique, préfixe du groupe : gr3_regle_001, gr3_regle_002...
%%   Hypothese    Atome stable (minuscules, sans accents, '_' pour les espaces).
%%   Antecedents  Liste d'atomes : faits nécessaires pour déclencher la règle.
%%   Score        Nombre entre 0 et 1 (PAS une probabilité clinique).
%%   Source       Référence précise et vérifiable (atome), jamais vide.
%%
%% Dépendances : aucune (fichier de faits uniquement, pas de logique ici).
%%
%% Exemple d'utilisation (depuis le moteur) :
%%   ?- regle(Id, H, Ant, Score, Src).
%%   ?- regle(gr3_regle_001, H, Ant, S, Src).
%%
%% ATTENTION : les deux règles ci-dessous sont des EXEMPLES TECHNIQUES.
%% Les scores et les sources sont des valeurs à remplacer par les données
%% documentées par le groupe avant toute utilisation.
%% ============================================================================

:- encoding(utf8).

% Ce fichier partage regle/5 avec maladies_febriles.pl et maladies_digestives.pl.
% Ces deux directives évitent les erreurs/avertissements au chargement
% (à confirmer avec G1 et G5 que cette approche est bien celle retenue).
:- multifile regle/5.
:- discontiguous regle/5.

% ----------------------------------------------------------------------------
% EXEMPLE 1 (à remplacer)
% ----------------------------------------------------------------------------
regle(gr3_regle_001,
      bronchite_aigue,                       % hypothèse
      [toux, expectoration],                 % antécédents
      0.50,                                  % score (à justifier, voir README)
      source_a_completer).                   % source (à remplir)

% ----------------------------------------------------------------------------
% EXEMPLE 2 (à remplacer)
% ----------------------------------------------------------------------------
regle(gr3_regle_002,
      asthme,
      [difficulte_respiratoire, sifflements],
      0.60,
      source_a_completer).

% ----------------------------------------------------------------------------
% Ajouter les nouvelles règles ci-dessous, une par bloc, en incrémentant
% l'identifiant (gr3_regle_003, gr3_regle_004, ...).
% ----------------------------------------------------------------------------
