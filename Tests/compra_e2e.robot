*** Settings ***
Documentation    Prueba E2E (end-to-end) para https://www.demoblaze.com/
...
...              Este único caso de prueba ejecuta el flujo completo de compra del sitio:
...                1. Registro de usuario nuevo.
...                2. Inicio de sesión.
...                3. Navegación entre categorías y selección de productos.
...                4. Agregar múltiples productos al carrito.
...                5. Actualización del carrito (eliminar un producto).
...                6. Completar el formulario de compra (Place Order).
...                7. Confirmar la compra y validar el mensaje de éxito.
...                8. Cerrar sesión.
...
...              Materia:   Pruebas de Software
...              Carrera:   Ingeniería en Software
Resource         ../Keywords/keywords.robot
Test Setup       Abrir Navegador en DemoBlaze
Test Teardown    Cerrar Navegador


*** Test Cases ***
TC_E2E_Flujo_Compra_Completo
    [Documentation]    Prueba end-to-end del flujo de compra completo en demoblaze.com.
    ...
    ...                Resultado esperado: el usuario puede registrarse, iniciar sesión,
    ...                navegar el catálogo, agregar y eliminar productos del carrito,
    ...                completar la compra y cerrar sesión sin errores.
    [Tags]    e2e    smoke    compra

    ${usuario}=    Generar Usuario Unico
    Registrar Usuario Nuevo                     ${usuario}    ${PASSWORD_PRUEBA}
    Iniciar Sesion                              ${usuario}    ${PASSWORD_PRUEBA}
    Verificar Usuario Autenticado               ${usuario}

    Seleccionar Categoria                       ${CAT_PHONES}
    Verificar Producto Visible en Catalogo      ${PRODUCTO_PHONE}
    Abrir Detalle de Producto                   ${PRODUCTO_PHONE}
    Agregar Producto Actual al Carrito

    Ir a Home
    Seleccionar Categoria                       ${CAT_LAPTOPS}
    Verificar Producto Visible en Catalogo      ${PRODUCTO_LAPTOP}
    Abrir Detalle de Producto                   ${PRODUCTO_LAPTOP}
    Agregar Producto Actual al Carrito

    Ir al Carrito
    Verificar Producto en Carrito                    ${PRODUCTO_PHONE}
    Verificar Producto en Carrito                    ${PRODUCTO_LAPTOP}
    Verificar Cantidad de Productos en Carrito       2
    Eliminar Producto del Carrito                    ${PRODUCTO_PHONE}
    Verificar Producto No Esta en Carrito            ${PRODUCTO_PHONE}
    Verificar Cantidad de Productos en Carrito       1

    Hacer Click en Place Order
    Llenar Formulario de Compra
    ...    ${ORDEN_NOMBRE}    ${ORDEN_PAIS}    ${ORDEN_CIUDAD}
    ...    ${ORDEN_TARJETA}   ${ORDEN_MES}     ${ORDEN_ANIO}
    Confirmar Compra
    Verificar Mensaje de Compra Exitosa
    Cerrar Modal de Confirmacion

    Cerrar Sesion
    Verificar Usuario No Autenticado
