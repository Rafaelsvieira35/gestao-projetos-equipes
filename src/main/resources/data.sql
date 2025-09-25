-- Usuários (senha fictícia, em produção deve ser hash)
INSERT INTO usuarios (id, nome, cpf, email, cargo, login, senha_hash, perfil)
VALUES 
  (1, 'Administrador do Sistema', '111.111.111-11', 'admin@sistema.com', 'Administrador', 'admin', '123456', 'ADMIN'),
  (2, 'Maria Gerente', '222.222.222-22', 'maria@sistema.com', 'Gerente de Projetos', 'maria', '123456', 'GERENTE'),
  (3, 'João Colaborador', '333.333.333-33', 'joao@sistema.com', 'Desenvolvedor', 'joao', '123456', 'COLABORADOR');

-- Equipes
INSERT INTO equipes (id, nome, descricao)
VALUES 
  (1, 'Equipe Alpha', 'Equipe principal de desenvolvimento');

-- Relacionar equipe com usuários (membros)
INSERT INTO equipes_membros (equipe_id, usuario_id)
VALUES
  (1, 2), -- Maria Gerente
  (1, 3); -- João Colaborador

-- Projetos
INSERT INTO projetos (id, nome, descricao, data_inicio, data_termino_prevista, status, gerente_id)
VALUES 
  (1, 'Implantação do Sistema', 'Projeto acadêmico de gestão de equipes', '2025-10-01', '2025-11-15', 'EM_ANDAMENTO', 2);

-- Relacionar equipe com projeto
INSERT INTO equipes_projetos (equipe_id, projeto_id)
VALUES
  (1, 1);

-- Tarefas
INSERT INTO tarefas (id, titulo, descricao, status, prazo, projeto_id, responsavel_id)
VALUES
  (1, 'Modelar entidades principais', 'Criar classes Usuario, Equipe, Projeto e Tarefa', 'CONCLUIDA', '2025-10-05', 1, 3),
  (2, 'Implementar API de Projetos', 'Criar controller e endpoints REST para Projeto', 'EM_ANDAMENTO', '2025-10-15', 1, 3);
