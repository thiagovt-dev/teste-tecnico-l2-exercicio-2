# Horários de Aula (SQL + Node simples)

Este projeto responde ao Exercício 2 usando uma abordagem direta e limpa, sem frameworks. Optei por SQL puro para a parte relacional e um script Node.js minimalista para calcular os horários livres por sala. Para facilitar a avaliação, há um ambiente Docker com MySQL e Adminer.

## Stack
- MySQL 8 (Docker)
- SQL puro para modelagem e consultas
- Node.js (apenas `mysql2`) para listar salas com períodos livres e ocupados

## Como rodar
```bash
npm install
docker compose up -d
npm run db:setup
npm run db:seed
```

### Relatório 1 — horas comprometidas por professor
```bash
npm run prof:hours
```

### Relatório 2 — salas com horários livres e ocupados
```bash
npm run rooms
DAY=2 OPEN=08:00 CLOSE=20:00 npm run rooms:custom
```

## Arquivos
- `docker-compose.yml`: sobe MySQL e Adminer
- `schema.sql`: tabelas essenciais baseadas no ER do enunciado
- `seed.sql`: dados de exemplo
- `queries.sql`: consulta com a soma de horas por professor
- `app.js`: script Node que retorna, em JSON, por sala e dia, os períodos ocupados e os intervalos livres dentro de uma janela configurável
- `package.json`: scripts de conveniência

Adminer disponível em `http://localhost:8080` (Server: db, User: app, Password: app, Database: school).
