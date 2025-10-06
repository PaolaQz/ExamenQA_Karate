Feature: Crear Order

  Background:
    * url 'https://petstore.swagger.io/v2/store/order'

    @idOrder
    Scenario: create Order

      * def order =
      """
       {
        "id": 5,
        "petId": 0,
        "quantity": 2,
        "shipDate": "2025-10-01T23:46:08.730Z",
        "status": "placed",
        "complete": true
      }
      """

      Given url 'https://petstore.swagger.io/v2/store/order'
      And request order
      When method post
      Then status 200

      * def idOrder = response.id
      * print 'El ID creado es: ', idOrder