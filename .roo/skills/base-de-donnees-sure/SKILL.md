---
name: base-de-donnees-sure
description: Modéliser une base relationnelle (PostgreSQL, Supabase) et écrire des migrations sûres - schéma normalisé, contraintes, index, sécurité au niveau des lignes (RLS), migrations réversibles sans perte de données. À utiliser pour tout schéma, migration ou requête lourde.
modeSlugs:
  - expert-bdd
---

# Base de données sûre

## Modélisation
- Une table par entité, clé primaire `id` (UUID ou bigint identity), `created_at`/`updated_at`
  en `timestamptz`.
- Contraintes dans la base, pas seulement dans le code : `NOT NULL`, `UNIQUE`, `CHECK`, clés
  étrangères avec `ON DELETE` choisi explicitement.
- Montants en `numeric` (jamais `float`), énumérations en type `enum` ou table de référence.
- Normaliser jusqu'à la 3e forme normale ; dénormaliser seulement pour une requête mesurée.

## Index
Index sur chaque clé étrangère et sur les colonnes filtrées ou triées souvent. Vérifiez avec
`EXPLAIN ANALYZE` avant d'ajouter des index « au cas où ».

## Supabase / RLS
Activez la RLS sur **toutes** les tables exposées. Une politique par opération (select, insert,
update, delete) basée sur `auth.uid()`. La clé `service_role` ne va jamais côté client.
Testez une lecture avec un autre utilisateur : elle doit renvoyer 0 ligne.

## Migrations
- Un fichier par changement, horodaté, dans le dossier du projet (`supabase/migrations`,
  `drizzle`, `prisma/migrations`…), avec sa migration inverse ou une note de retour arrière.
- Changement sans interruption : ajouter la colonne (nullable) → remplir → rendre obligatoire ;
  ne jamais renommer ou supprimer une colonne encore lue par le code déployé.
- **Aucune migration destructrice (DROP, DELETE de masse, TRUNCATE) sans accord écrit de
  l'utilisateur et sauvegarde vérifiée.**

## Livrable
Migration(s), schéma résumé (Mermaid `erDiagram`) dans `docs/architecture/`, requêtes de test.
