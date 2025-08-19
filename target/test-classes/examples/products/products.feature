Feature: Pruebas de productos

Background:
  * url 'https://fakestoreapi.com'


#GET
Scenario: GET/Obtener todos los usuarios
    Given path '/products'
    When method GET
    Then status 200

  Scenario: GET/Obtener un error 404 not found
    Given path '/product'
    When method GET
    Then status 404

  #POST
  Scenario: POST/Crear un producto
    * def create_product_request =
    """
    {
      "id": 21,
      "title": "string",
      "price": 0.1,
      "description": "string",
      "category": "string",
      "image": "http://example.com"
      }
    """
    Given path '/products'
    And request create_product_request
    When method post
    Then status 201

    #Definimos nuevas variables para validar el resultado esperado en el Id y el Title
    * def expectedId = create_product_request.id
    * def expectedTitle = create_product_request.title

    And match response.id == expectedId
    And match response.title == expectedTitle


  @bad_request
  Scenario: POST/Crear un producto usando archivo externo
    * header Content-Type = 'application/json'

    # 1) Leer el archivo JSON externo
    * def Payload = read('classpath:test/post.json')
    * print Payload

    # 2) Construir la petición con ese payload
    Given path 'products/'
    And request Payload
    When method post

    # 3) Validar el status
    Then status 201


  Scenario: POST/Crear Producto 404 not found
    * def not_found_product_request =
    """
    {
      "id": 21,
      "title": "string",
      "price": 0.1,
      "description": "string",
      "category": "string",
      "image": "http://example.com"
      }
    """
    Given path '/product'
    And request not_found_product_request
    When method post
    Then status 404


  Scenario: POST/Crear Crear un producto 400 bad request
    #bad request
    # Nota importante:
    #Si usas fakestoreapi.com, ese servicio no siempre devuelve 400, muchas veces acepta cualquier cosa y devuelve 200 o 201, porque es solo de prueba.
    # En un backend real, con validaciones, sí recibirías el 400 esperado
    * def crear_bad_request_product_request =
    """
    {
        "id": "",
        "title": "",
        "price": -1,
        "description": "",
        "category": "",
        "image": ""
      }
    """
    Given path '/product/20'
    And request crear_bad_request_product_request
    When method post
    Then status 400



  #PUT
  Scenario: PUT/Actualizar un producto 200
    * def actualizar_product_request =
    """
    {
      "id": 20,
      "title": "string",
      "price": 0.1,
      "description": "string",
      "category": "string",
      "image": "http://example.com"
      }
    """
    Given path '/products/20'
    And request actualizar_product_request
    When method put
    Then status 200

    #Definimos nuevas variables para validar el resultado esperado en el Id y el Title
    * def expectedId = actualizar_product_request.id
    * def expectedTitle = actualizar_product_request.title

    And match response.id == expectedId
    And match response.title == expectedTitle

  Scenario: PUT/Actualizar un producto 404 not found
    * def actualizar_not_found_product_request =
    """
    {
      "id": 20,
      "title": "string",
      "price": 0.1,
      "description": "string",
      "category": "string",
      "image": "http://example.com"
      }
    """
    Given path '/product/20'
    And request actualizar_not_found_product_request
    When method put
    Then status 404


  Scenario: PUT/Actualizar un producto 400 bad request
    #bad request
    # Nota importante:
    #Si usas fakestoreapi.com, ese servicio no siempre devuelve 400, muchas veces acepta cualquier cosa y devuelve 200 o 201, porque es solo de prueba.
    # En un backend real, con validaciones, sí recibirías el 400 esperado
    * def actualizar_bad_request_product_request =
    """
    {
        "id": "",
        "title": "",
        "price": -1,
        "description": "",
        "category": "",
        "image": ""
      }
    """
    Given path '/product/20'
    And request actualizar_bad_request_product_request
    When method put
    Then status 400

  #DELETE
  Scenario: DELETE/Borrar un producto 200
    * def borrar_product_request =
    """
    {
    "id":20,
    "title":"DANVOUY Womens T Shirt Casual Cotton Short",
    "price":12.99,
    "description":"95%Cotton,5%Spandex, Features: Casual, Short Sleeve, Letter Print,V-Neck,Fashion Tees, The fabric is soft and has some stretch., Occasion: Casual/Office/Beach/School/Home/Street. Season: Spring,Summer,Autumn,Winter.",
    "category":"women's clothing",
    "image":"https://fakestoreapi.com/img/61pHAEJ4NML._AC_UX679_.jpg",
    "rating":{
              "rate":3.6,
              "count":145}
              }
    """
    Given path '/products/20'
    And request borrar_product_request
    When method delete
    Then status 200

    #Definimos nuevas variables para validar el resultado esperado en el Id y el Title
    * def expectedId = borrar_product_request.id
    * def expectedTitle = borrar_product_request.title

    And match response.id == expectedId
    And match response.title == expectedTitle

  Scenario: DELETE/Borrar un producto 404 not found
    * def borrar_not_found_product_request =
    """
    {
      "id": 20,
      "title": "string",
      "price": 0.1,
      "description": "string",
      "category": "string",
      "image": "http://example.com"
      }
    """
    Given path '/product/20'
    And request borrar_not_found_product_request
    When method delete
    Then status 404


  Scenario: DELETE/Borrar un producto 400 bad request
    #bad request
    # Nota importante:
    #Si usas fakestoreapi.com, ese servicio no siempre devuelve 400, muchas veces acepta cualquier cosa y devuelve 200 o 201, porque es solo de prueba.
    # En un backend real, con validaciones, sí recibirías el 400 esperado
    * def borrar_bad_request_product_request =
    """
    {
        "id": "",
        "title": "",
        "price": -1,
        "description": "",
        "category": "",
        "image": ""
      }
    """
    Given path '/product/20'
    And request borrar_bad_request_product_request
    When method delete
    Then status 400
