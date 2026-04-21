*** Settings ***
Documentation    Palabras clave (keywords) reutilizables para la prueba E2E
...              en demoblaze.com. Organizadas por dominio funcional:
...              Setup, Autenticación, Navegación, Carrito y Compra.
Library          SeleniumLibrary
Library          DateTime
Resource         ../Variables/variables.robot


*** Keywords ***
Abrir Navegador en DemoBlaze
    [Documentation]    Abre el navegador, carga demoblaze.com y espera a que
    ...                la navbar esté lista.
    Open Browser                     ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait       3s
    Wait Until Element Is Visible    ${LINK_LOGIN}    timeout=${TIMEOUT}

Cerrar Navegador
    Close Browser


Generar Usuario Unico
    [Documentation]    Genera un username único basado en el timestamp actual,
    ...                para evitar el error "This user already exist" al
    ...                re-ejecutar la suite.
    ${timestamp}=    Get Time    epoch
    ${usuario}=      Set Variable    pruebaUser${timestamp}
    RETURN    ${usuario}


Registrar Usuario Nuevo
    [Documentation]    Abre el modal de Sign up, llena los datos y envía. Verifica
    ...                el alert de éxito.
    [Arguments]    ${usuario}    ${password}
    Click Element                    ${LINK_SIGNUP}
    Wait Until Element Is Visible    ${INPUT_SIGN_USERNAME}    timeout=${TIMEOUT}
    Sleep    1s
    Input Text                       ${INPUT_SIGN_USERNAME}    ${usuario}
    Input Text                       ${INPUT_SIGN_PASSWORD}    ${password}
    Click Element                    ${BTN_SIGNUP_SUBMIT}
    Wait Until Keyword Succeeds      10x    1s    Alert Should Be Present    Sign up successful.
    Sleep    1s

Iniciar Sesion
    [Documentation]    Abre el modal de Log in, ingresa credenciales y envía.
    ...                Verifica que aparezca el enlace "Log out".
    [Arguments]    ${usuario}    ${password}
    Click Element                    ${LINK_LOGIN}
    Wait Until Element Is Visible    ${INPUT_LOGIN_USERNAME}    timeout=${TIMEOUT}
    Sleep    1s
    Input Text                       ${INPUT_LOGIN_USERNAME}    ${usuario}
    Input Text                       ${INPUT_LOGIN_PASSWORD}    ${password}
    Click Element                    ${BTN_LOGIN_SUBMIT}
    Wait Until Element Is Visible    ${LINK_LOGOUT}    timeout=${TIMEOUT}

Cerrar Sesion
    Wait Until Element Is Visible    ${LINK_LOGOUT}    timeout=${TIMEOUT}
    Click Element                    ${LINK_LOGOUT}
    Wait Until Element Is Visible    ${LINK_LOGIN}     timeout=${TIMEOUT}

Verificar Usuario Autenticado
    [Documentation]    Valida que la navbar muestre "Welcome <usuario>" y el
    ...                enlace de Log out.
    [Arguments]    ${usuario}
    Element Should Be Visible        ${LINK_LOGOUT}
    Element Should Contain           ${LBL_WELCOME_USER}    Welcome ${usuario}

Verificar Usuario No Autenticado
    Element Should Be Visible        ${LINK_LOGIN}
    Element Should Not Be Visible    ${LINK_LOGOUT}


Ir a Home
    Click Element                    ${LINK_HOME}
    Wait Until Element Is Visible    ${PRODUCT_CARDS}    timeout=${TIMEOUT}

Seleccionar Categoria
    [Documentation]    Hace clic sobre una categoría del sidebar. Demoblaze
    ...                re-renderiza la lista de productos vía JavaScript, por eso
    ...                se incluye una pequeña espera.
    [Arguments]    ${categoria_locator}
    Click Element    ${categoria_locator}
    Sleep    1s

Verificar Producto Visible en Catalogo
    [Arguments]    ${nombre_producto}
    Wait Until Page Contains    ${nombre_producto}    timeout=${TIMEOUT}


Abrir Detalle de Producto
    [Documentation]    Navega desde el catálogo a la página de detalle del producto.
    [Arguments]    ${nombre_producto}
    Wait Until Page Contains         ${nombre_producto}    timeout=${TIMEOUT}
    Click Link                       ${nombre_producto}
    Wait Until Element Is Visible    ${BTN_ADD_TO_CART}    timeout=${TIMEOUT}

Agregar Producto Actual al Carrito
    [Documentation]    Hace clic en "Add to cart" y acepta el alert
    ...                "Product added." que lanza la aplicación.
    Click Element                    ${BTN_ADD_TO_CART}
    Wait Until Keyword Succeeds      10x    1s    Alert Should Be Present    Product added.

Ir al Carrito
    Click Element                    ${LINK_CART}
    Wait Until Element Is Visible    ${CART_TABLE_BODY}    timeout=${TIMEOUT}
    Sleep    1s

Verificar Producto en Carrito
    [Arguments]    ${nombre_producto}
    Wait Until Page Contains Element
    ...    xpath=//td[normalize-space()='${nombre_producto}']    timeout=${TIMEOUT}

Verificar Producto No Esta en Carrito
    [Arguments]    ${nombre_producto}
    Wait Until Page Does Not Contain Element
    ...    xpath=//td[normalize-space()='${nombre_producto}']    timeout=${TIMEOUT}

Verificar Cantidad de Productos en Carrito
    [Arguments]    ${cantidad_esperada}
    ${filas}=    Get WebElements    ${CART_ROWS}
    Length Should Be    ${filas}    ${cantidad_esperada}

Eliminar Producto del Carrito
    [Documentation]    Localiza el renglón del producto por su nombre y hace clic
    ...                en su botón "Delete".
    [Arguments]    ${nombre_producto}
    Click Link
    ...    xpath=//tr[td[normalize-space()='${nombre_producto}']]//a[normalize-space()='Delete']
    Sleep    2s    # Demoblaze usa AJAX para re-renderizar el carrito


Hacer Click en Place Order
    Click Element                    ${BTN_PLACE_ORDER}
    Wait Until Element Is Visible    ${INPUT_ORDER_NAME}    timeout=${TIMEOUT}
    Sleep    1s

Llenar Formulario de Compra
    [Documentation]    Captura todos los campos del formulario de Place Order.
    [Arguments]    ${nombre}    ${pais}    ${ciudad}    ${tarjeta}    ${mes}    ${anio}
    Input Text    ${INPUT_ORDER_NAME}       ${nombre}
    Input Text    ${INPUT_ORDER_COUNTRY}    ${pais}
    Input Text    ${INPUT_ORDER_CITY}       ${ciudad}
    Input Text    ${INPUT_ORDER_CARD}       ${tarjeta}
    Input Text    ${INPUT_ORDER_MONTH}      ${mes}
    Input Text    ${INPUT_ORDER_YEAR}       ${anio}

Confirmar Compra
    Click Element    ${BTN_PURCHASE}

Verificar Mensaje de Compra Exitosa
    Wait Until Element Is Visible    ${MSG_PURCHASE_CONFIRM}    timeout=${TIMEOUT}

Cerrar Modal de Confirmacion
    [Documentation]    Cierra la SweetAlert de confirmación.
    ...
    ...                Particularidad de Demoblaze: la función purchaseOrder() NO
    ...                cierra el modal Bootstrap de Place Order, solamente muestra
    ...                la SweetAlert encima. Al cerrar la SweetAlert, el modal
    ...                Bootstrap sigue en el DOM y su .modal-body intercepta los
    ...                clics en la navbar (incluido "Log out").
    ...
    ...                Solución: tras cerrar la SweetAlert, navegamos explícitamente
    ...                al home. Esto tira el DOM viejo y nos deja en un estado
    ...                limpio, igual a lo que haría un usuario real al hacer clic
    ...                en el logo del sitio.
    Click Element                        ${BTN_OK_CONFIRM}
    Wait Until Element Is Not Visible    ${MSG_PURCHASE_CONFIRM}    timeout=${TIMEOUT}
    Go To                                ${URL}
    Wait Until Element Is Visible        ${LINK_LOGOUT}    timeout=${TIMEOUT}
