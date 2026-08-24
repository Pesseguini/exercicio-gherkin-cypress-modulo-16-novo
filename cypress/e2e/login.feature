#language: pt

Funcionalidade: Login no sistema
  Como um usuário cadastrado
  Quero fazer o login no sistema
  Para acessar a minha conta e utilizar os recursos

  Contexto:
    Dado que estou na página de login

  Cenário: Login com sucesso com credenciais válidas
  
    Quando preencho o campo de usuário "admin@biblioteca.com"
    E preencho o campo de senha "admin123"
    E clico no botão de login
    Então sou direcionado para a página interna do sistema
   

  Cenário: Tentativa de login com senha inválida
    Quando preencho o campo de usuário "usuario_valido@teste.com"
    E preencho o campo de senha "senhaIncorreta"
    E clico no botão de login
    Então devo ver uma mensagem de erro informando que os dados são inválidos


    Cenário: Tentar fazer login com e-mail inválido (sem arroba)
    Dado que estou na página de login
    Quando preencho o campo de usuário "adminbiblioteca.com"
    E preencho o campo de senha "admin123"
    E clico no botão de login
    Então vejo uma mensagem de erro