
Feature: Crear usuario

Background:
* url baseUrl
* def generator = call read('classpath:resources/helpers/data-generator.js')

Scenario: Crear usuario correctamente

* def user = randomUser()

Given path '/usuarios'
And request user
When method POST

Then status 201
And match response.message == "Cadastro realizado com sucesso"
And match response._id == '#string'
