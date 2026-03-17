
Feature: Eliminar usuario

Background:
* url baseUrl
* def generator = call read('classpath:resources/helpers/data-generator.js')

Scenario: Eliminar usuario existente

* def user = randomUser()

Given path '/usuarios'
And request user

When method POST
Then status 201

* def id = response._id

Given path '/usuarios', id
When method DELETE

Then status 200
And match response.message == "Registro excluído com sucesso"
