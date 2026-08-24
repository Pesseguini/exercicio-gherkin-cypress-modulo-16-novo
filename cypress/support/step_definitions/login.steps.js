import { Given, When, Then, DataTable } from '@badeball/cypress-cucumber-preprocessor';

Given(`que estou na página de login`, () => {
    cy.visit('login.html')
});

When(`preencho o campo de usuário {string}`, (email) => {
    cy.get('#email').type(email)
});

When(`preencho o campo de senha {string}`, (senha) => {
    cy.get('#password').type(senha)
});

When(`clico no botão de login`, () => {
  cy.get('#login-btn').click()
});

Then(`sou direcionado para a página interna do sistema`, () => {
    cy.get('h1').should('contain','Painel Administrativo')
});

Then(`devo ver uma mensagem de erro informando que os dados são inválidos`, () => {
    cy.get('#alert-container').should('contain','Email ou senha incorretos.')
});
Then(`vejo uma mensagem de erro`, () => {
   cy.get(':nth-child(1) > .invalid-feedback').should('contain','Por favor, insira um email válido.')
})