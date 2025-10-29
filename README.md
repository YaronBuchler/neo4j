# neo4j
Este repositório contém um dataset de exemplo para Neo4j em formato Cypher. O arquivo principal de carga é [all.cypher](all.cypher), que cria nós (USERS, MOVIES, SERIES, ACTORS, DIRECTORS, GENRES), constraints e relacionamentos (incluindo avaliações WATCHED).

## Conteúdo
- all.cypher — script Cypher que cria o grafo com:
  - Constraints de unicidade
  - Nós de usuários, filmes, séries, atores, diretores e gêneros
  - Relacionamentos ACTED_IN, DIRECTED, IN_GENRE e WATCHED (com rating)

Abra o arquivo: [all.cypher](all.cypher)

## Pré-requisitos
- Neo4j (Desktop, Aura ou servidor local)
- cypher-shell (opcional) ou Neo4j Browser

## Como carregar o dataset

Opção 1 — Neo4j Browser
1. Abra o Neo4j Browser (http://localhost:7474 ou instância remota).
2. Copie e cole o conteúdo de [all.cypher](all.cypher) e execute.

Opção 2 — cypher-shell
```sh
cat [all.cypher](http://_vscodecontentref_/2) | cypher-shell -u <username> -p <password>
#aa