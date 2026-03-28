# Banco de Dados — Observatório COVID-19

Sistema de banco de dados relacional para monitoramento de pacientes internados com SARS-CoV-2, desenvolvido em **MySQL**.

## Funcionalidades

| # | Módulo | Descrição |
|---|--------|-----------|
| 1 | Hospitais de Referência | Cadastro de hospitais com endereço e macro região |
| 2 | Profissionais da Saúde | Cadastro de médicos e enfermeiros vinculados a hospitais |
| 3 | Entrada de Pacientes | Registro de pacientes com dados pessoais, contato e afiliações |
| 4 | Internação | Registro de internação vinculando paciente ao hospital |
| 5 | Registros Clínicos | Sintomas, sinais clínicos e acompanhantes por internação |
| 6 | Controle de Exames | Exames solicitados por médicos a pacientes |
| 7 | Evolução do Quadro | Acompanhamento clínico com desfecho (alta/transferência/óbito) |
| 8 | Tratamentos | Registro de tratamentos, medicações e alergias |
| 9 | Controle de Permissões | Usuários com perfis e permissões de acesso |

## Estrutura de Arquivos

```text
├── Creates_tables.sql         # Script de criação das tabelas (20 tabelas)
├── Insert_values.sql          # Script de inserção de dados de exemplo
├── consultas.sql              # Consultas SQL (questões A–E)
├── doc/
│   ├── DER.pdf                # Diagrama Entidade-Relacionamento
│   ├── ProjetoRelacional.pdf  # Projeto Lógico Relacional
│   └── Dicionario_de_Dados.pdf # Dicionário abrangente da modelagem
└── README.md
```

## Como Executar

1. Instalar **MySQL 8.0+** ou **MariaDB 10.5+**
2. Executar o script de criação:
   ```sql
   SOURCE Creates_tables.sql;
   ```
3. Inserir os dados de exemplo:
   ```sql
   SOURCE Insert_values.sql;
   ```
4. Executar as consultas:
   ```sql
   SOURCE consultas.sql;
   ```

## Modelo do Banco

- **20 tabelas** organizadas em 9 módulos
- **Banco:** `ObservatorioCovid19`
- **SGBD:** MySQL / MariaDB

### Entidades Principais

`Hospital` · `Profissional` · `Medico` · `Enfermeiro` · `Paciente` · `Internacao` · `Sintoma` · `Sinais_Clinicos` · `Acompanhante` · `Exame` · `Evolucao_Clinica` · `Tratamento` · `Registro_Tratamento` · `Medicacao` · `Alergia` · `Usuario` · `Permissao`

### Tabelas Associativas

`profissional_atende_paciente` · `paciente_toma_medicacao` · `paciente_possui_alergia`

## Documentação

O projeto completo (DER, Projeto Lógico Relacional e Scripts SQL) está disponível nos arquivos incluídos no repositório.