Sistema de Gestão de Projetos e Equipes

Projeto acadêmico desenvolvido em Java 17 + Spring Boot, utilizando arquitetura MVC e conceitos de Programação Orientada a Objetos (POO).
O sistema permite gerenciar usuários, equipes, projetos e tarefas, garantindo organização, divisão de responsabilidades e acompanhamento do andamento dos trabalhos.

⸻

Funcionalidades
	•	Cadastro e gerenciamento de Usuários (Administrador, Gerente e Colaborador).
	•	Cadastro de Equipes, com descrição e membros vinculados.
	•	Cadastro de Projetos, com gerente responsável, datas de início/fim e status (Planejado, Em Andamento, Concluído, Cancelado).
	•	Cadastro de Tarefas vinculadas a projetos, com responsável, prazo e status.
	•	Relatórios e consultas básicas de andamento.

⸻

Arquitetura
	•	MVC: separação em Controller, Service, Repository e Domain.
	•	POO: classes Usuario, Equipe, Projeto e Tarefa, com encapsulamento, composição e enums (PerfilUsuario, StatusProjeto, StatusTarefa).
	•	Camadas bem definidas: regras de negócio no Service, persistência no Repository e comunicação via Controller.

⸻

Tecnologias Utilizadas
	•	Java 17
	•	Spring Boot (Web, Data JPA, Validation)
	•	H2 Database (ambiente de testes) / PostgreSQL (produção)
	•	Lombok
	•	Maven
	•	Postman/Insomnia para testes de API

  Como Executar
	1.	Clone o repositório:
  bash git clone https://github.com/Rafaelsvieira35/gestao-projetos-equipes.git

  2.	Entre na pasta:
     cd gestao-projetos-equipes

  3.	Rode o projeto:
     mvn spring-boot:run

      4.	A API estará disponível em:
 http://localhost:8080

Console H2 (dev):
 http://localhost:8080/h2-console
	•	JDBC URL: jdbc:h2:mem:pmdb

⸻

🧪 Endpoints Principais

Usuários
	•	POST /api/usuarios → Cadastrar usuário
	•	GET /api/usuarios → Listar usuários

Equipes
	•	POST /api/equipes → Criar equipe
	•	POST /api/equipes/{id}/membros?usuarioId=1 → Adicionar membro

Projetos
	•	POST /api/projetos → Criar projeto
	•	PATCH /api/projetos/{id}/status?status=EM_ANDAMENTO → Atualizar status

Tarefas
	•	POST /api/projetos/{id}/tarefas → Criar tarefa
	•	PATCH /api/tarefas/{id}/status?status=CONCLUIDA → Atualizar tarefa

  Exemplo de Requisição (Criar Projeto)
  POST /api/projetos
{
  "nome": "Implantação do Sistema",
  "descricao": "Projeto acadêmico de gestão de equipes",
  "dataInicio": "2025-10-01",
  "dataTerminoPrevista": "2025-11-15",
  "gerenteId": 1
}
  Boas Práticas Utilizadas
	•	Encapsulamento dos atributos.
	•	Validações com Bean Validation.
	•	Comentários e código limpo.
	•	Separação de responsabilidades por camadas.

⸻

📄 Licença

Uso acadêmico/educacional.
