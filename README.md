================================================================================
Projeto Final da Disciplina de Banco de Dados 01
Sistema de Loja Virtual de Videogames
Discente: Mateus Costa Sanches
Docente: Murilo Varges da Silva
================================================================================



1. DESCRIÇÃO DO PROJETO
--------------------------------------------------------------------------------
Este projeto visa modelar um sistema de banco de dados para uma loja virtual de 
videogames, inspirada em lojas já existentes como Steam, GOG e Epic Games. O 
problema atendido baseia-se em armazenar dados quanto a informações de produtos 
(jogos), informações de usuários (usuários comuns e desenvolvedores), compras e 
pagamentos e interações entre estes itens. 

Dessa forma, os principais usuários do sistema baseiam-se nos clientes (usuários 
finais do sistema), que realizam compras, avaliam jogos que jogaram e mudam 
informações de perfil, desenvolvedoras, que publicam seus jogos, e por fim, 
administradores do banco de dados, que alteram o status dos demais usuários e 
conteúdos.



2. AMBIENTE E FERRAMENTAS UTILIZADAS
--------------------------------------------------------------------------------
- SGBD: PostgreSQL (Versão 18.6)
- Ferramenta Cliente: Terminal (psql)
- Sistema Operacional de Testes: Windows 11



3. CRIAÇÃO E CONEXÃO AO BANCO DE DADOS
--------------------------------------------------------------------------------
O trecho inicial do script 01_estrutura.sql apresenta a criação do banco de dados
e a conexão com o banco, abaixo em mais detalhes:
Via terminal (psql):

1. Acessar o PostgreSQL com o usuário padrão;

2. Criar o banco de dados do projeto:
   CREATE DATABASE projeto_final_bd01;

3. Acessar o banco de dados vazio recém-criado:
   \c projeto_final_bd01



4. ORDEM DE EXECUÇÃO DOS SCRIPTS
--------------------------------------------------------------------------------
Para garantir a integridade referencial (chaves estrangeiras e dependências), os 
arquivos devem ser executados na seguinte ordem:

1. [01_estrutura.sql] (DDL)
   - Cria o banco de dados, define as tabelas, atributos, chaves primárias 
     e chaves estrangeiras. 

2. [02_alteracoes.sql] (DDL)
   - Aplica alterações estruturais (ALTER TABLE) e cria as restrições 
     (constraints).

3. [03_dados.sql] (DML)
   - Realiza o povoamento inicial do banco, inserindo registros de todas as
     tabelas.

4. [04_consultas.sql] (DQL)
   - Executa as consultas de SELECT, JOIN, GROUP BY e as demais para a 
     validação dos dados.

5. [05_manipulacao.sql] (DML)
   - Executa operações UPDATE e DELETE simulando o funcionamento dinâmico 
     do sistema.

6. [06_testes_integridade.sql] (DML)
   - Executa comandos inválidos para comprovar que as restrições (PK, FK, 
     CHECK, UNIQUE, NOT NULL) bloqueiam inconsistências.

7. [99_limpeza.sql] (DDL)
   - Remove as tabelas/objetos e apaga o banco de dados para resetar o 
     ambiente de testes.



5. ESTADO DE REFERÊNCIA DAS CONSULTAS
--------------------------------------------------------------------------------
As consultas presentes no arquivo 04_consultas.sql foram projetadas e 
validadas considerando o estado inicial do banco de dados — ou seja, logo 
após a execução do script 03_dados.sql e antes das modificações realizadas 
pelo script 05_manipulacao.sql.

Caso o arquivo 05_manipulacao.sql já tenha sido executado, os resultados das 
consultas refletirão as atualizações e exclusões aplicadas por ele. Para obter 
novamente os resultados originais de referência, reinicie o projeto (Seção 6) e 
execute apenas até o script 04_consultas.sql.



6. INSTRUÇÕES PARA REINICIAR O PROJETO (RESET)
--------------------------------------------------------------------------------
Para limpar o banco de dados e executar os testes novamente do zero:

1. No terminal psql, execute o script de limpeza fornecido no projeto:
   \i 99_limpeza.sql

2. Agora, basta executar novamente a partir do primeiro script:
   \i 01_estrutura.sql
   \i 02_alteracoes.sql
   \i 03_dados.sql
   \i 04_consultas.sql
   \i 05_manipulacao.sql
   \i 06_testes_integridade.sql
