Feature: Validar Order

  Background:
    * url 'https://petstore.swagger.io/v2/store/order/'
    * def result = call read('classpath:examples/orders/orders.feature')
    * def OrderCreada = result.idOrder

    * print 'El ID a validar es: ', OrderCreada
    * print 'la URL final es : ', 'https://petstore.swagger.io/v2/store/order/' + OrderCreada
Scenario: Validar Order Creada
Given path OrderCreada
When method get
Then status 200
And  match response.id == OrderCreada
  * print response
