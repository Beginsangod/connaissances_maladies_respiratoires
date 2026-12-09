# Groupe 3 — Base de connaissances respiratoire

Fichier à produire : `connaissances/maladies_respiratoires.pl`
Projet : système expert d'aide au diagnostic médical (outil **pédagogique** uniquement).

Ce README résume ce que le Groupe 3 doit respecter pour que son fichier soit
compatible avec le moteur (G5), l'interface (G6), les explications (G7) et la
gravité/incertitude (G8).

---

## 1. Le format d'une règle

Toutes les connaissances sont écrites avec **un seul prédicat** :

```prolog
regle(IdRegle, Hypothese, Antecedents, Score, Source).
```

| Champ | Type | Consigne |
|---|---|---|
| `IdRegle` | atome unique | Préfixe `gr3_` + numéro : `gr3_regle_001`, `gr3_regle_002`… Aucun doublon, ni dans notre fichier, ni avec les autres bases. |
| `Hypothese` | atome | Nom de l'affection. Il doit rester **stable** (l'interface le connaît). Ex. `bronchite_aigue`. Ne pas le renommer après l'avoir communiqué. |
| `Antecedents` | liste d'atomes | Les faits **tous** nécessaires pour déclencher la règle. Ex. `[toux, expectoration]`. |
| `Score` | nombre entre 0 et 1 | Poids de la règle. **Ce n'est pas une probabilité clinique.** La méthode de calcul est documentée par le G8. |
| `Source` | atome | Référence précise et vérifiable pour **chaque** règle (voir §3). |

### Exemple

```prolog
regle(gr3_regle_001,
      bronchite_aigue,
      [toux, expectoration],
      0.50,
      source_a_completer).
```

Lecture : « si les faits `toux` et `expectoration` sont présents, alors
l'hypothèse `bronchite_aigue` est avancée avec un score de 0.50, d'après la
source indiquée ».

> Les deux règles du fichier fourni sont des **exemples techniques**. Les
> hypothèses, scores et sources doivent être remplacés par ceux issus de votre
> recherche documentaire.

---

## 2. Convention pour les faits

Les faits dans `Antecedents` doivent être écrits :

- en **minuscules** ;
- **sans accents** ;
- **sans espaces** : on utilise le tiret du bas `_` ;
- avec **exactement le même identifiant** que dans le formulaire HTML, le JSON
  envoyé par `script.js` et les règles des autres groupes.

Exemples déjà communs au projet : `fievre`, `toux`, `fatigue`,
`difficulte_respiratoire`, `douleur_abdominale`.

Faits respiratoires possibles (**propositions**, à valider avec le G1 avant
usage, car un même fait doit avoir le même nom partout) :

`toux`, `toux_seche`, `expectoration`, `difficulte_respiratoire`,
`sifflements`, `douleur_thoracique`, `fievre`, `fatigue`, `essoufflement_effort`

> Si vous avez besoin d'un nouveau fait, envoyez-le au G1 : il sera ajouté à la
> liste commune (et donc au formulaire par le G6).

---

## 3. Sources

- Chaque règle doit avoir une source **précise et vérifiable** : guide de
  recommandations, article, manuel, page officielle, etc.
- Remplacer `source_a_completer` par un atome simple, par exemple
  `oms_2023_asthme` ou `ref_03`.
- Les références complètes (auteur, titre, année, lien, page) vont dans le
  livrable/rapport du groupe, avec une correspondance claire entre l'atome et la
  référence. Gardez un tableau : `atome source → référence complète`.

---

## 4. Règles de structure du fichier

1. Tout le fichier ne contient que des faits `regle/5` (pas de logique, pas
   d'autres prédicats exportés) ; les commentaires sont libres.
2. Les deux directives suivantes restent en tête du fichier, car `regle/5` est
   partagé entre trois fichiers :
   ```prolog
   :- multifile regle/5.
   :- discontiguous regle/5.
   ```
3. Chaque clause se termine par un **point** `.`
4. Les atomes sont en minuscules et sans accents. Si un atome ne respecte pas
   cette forme, il doit être entre apostrophes : à éviter.
5. Ne pas renommer ni déplacer le fichier, ne pas ajouter de fichier à la
   racine du projet.

---

## 5. Vérifier son fichier

Depuis le dossier du projet :

```bash
swipl connaissances/maladies_respiratoires.pl
```

Puis dans SWI-Prolog :

```prolog
?- regle(Id, H, Ant, Score, Src).            % liste toutes les règles
?- aggregate_all(count, regle(_,_,_,_,_), N). % nombre de règles
```

Contrôles à faire avant chaque livraison :

- [ ] le fichier se charge **sans erreur ni avertissement** ;
- [ ] tous les `IdRegle` sont uniques et commencent par `gr3_` ;
- [ ] chaque `Score` est compris entre 0 et 1 ;
- [ ] chaque `Source` est renseignée (plus de `source_a_completer`) ;
- [ ] tous les faits suivent la convention (§2) et figurent dans la liste commune ;
- [ ] chaque hypothèse a un nom stable communiqué au G1 et au G6.

Vérification rapide des doublons d'identifiants :

```prolog
?- regle(Id,_,_,_,_), aggregate_all(count, regle(Id,_,_,_,_), N), N > 1.
% doit répondre : false.
```

---

## 6. Points à valider avec les autres groupes

- **G1** : liste commune des faits et des noms d'hypothèses ; confirmation de
  l'usage de `multifile`/`discontiguous`.
- **G5** : le moteur lit `regle/5` tel quel ; il n'attend rien d'autre de notre
  fichier.
- **G8** : méthode de calcul des scores, pour que nos valeurs soient cohérentes.
- **G6** : liste des hypothèses et des faits à afficher.

---

## 7. Rappel important

Le système est un **outil pédagogique**. Les règles ne constituent pas un avis
médical et les scores ne sont pas des probabilités cliniques.
