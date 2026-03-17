
Feature: Obtener lista de usuarios

Background:
#  * def baseUrl
  * url baseUrl

Scenario: Obtener todos los usuarios
Given path '/usuarios'
When method GET
Then status 200

#And match response.quantidade >= 0
And assert response.quantidade >= 0
And match response.usuarios == '#array'
