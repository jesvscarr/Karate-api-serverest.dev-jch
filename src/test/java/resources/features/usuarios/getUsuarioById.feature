
Feature: Buscar usuario por ID

Background:
* url baseUrl
* def generator = read('../../helpers/data-generator.js')

Scenario: Buscar usuario existente

  * def user = generator

Given path '/usuarios'
And request user
When method POST
Then status 201

* def id = response._id

Given path '/usuarios', id
When method GET
Then status 200
And match response._id == id
And match response.nome == user.nome
