
Feature: Actualizar usuario

Background:
* url baseUrl
* def generator = call read('classpath:resources/helpers/data-generator.js')

Scenario: Actualizar usuario existente

* def user = randomUser()

Given path '/usuarios'
And request user
When method POST
Then status 201

* def id = response._id

* def updatedUser =
'''
{
nome: "Usuario Actualizado",
email: "updated@test.com",
password: "123456",
administrador: "false"
}
'''

Given path '/usuarios', id
And request updatedUser
When method PUT

Then status 200
And match response.message == "Registro alterado com sucesso"
