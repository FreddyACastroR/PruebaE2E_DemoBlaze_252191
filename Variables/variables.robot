*** Settings ***
Documentation    Variables globales para la prueba E2E en demoblaze.com.
...              Incluye configuración de entorno, datos de prueba y todos los
...              localizadores. Centralizar los localizadores aquí permite
...              actualizarlos en un solo lugar si el sitio cambia.


*** Variables ***
${URL}                          https://www.demoblaze.com/
${BROWSER}                      chrome
${TIMEOUT}                      10s

# === Credenciales de prueba ===
${PASSWORD_PRUEBA}              Prueba123!
${ORDEN_NOMBRE}                 Juan Perez
${ORDEN_PAIS}                   Mexico
${ORDEN_CIUDAD}                 Ciudad Obregon
${ORDEN_TARJETA}                4111111111111111
${ORDEN_MES}                    12
${ORDEN_ANIO}                   2028
${PRODUCTO_PHONE}               Samsung galaxy s6
${PRODUCTO_LAPTOP}              Sony vaio i5
${LINK_HOME}                    id=nava
${LINK_CART}                    id=cartur
${LINK_LOGIN}                   id=login2
${LINK_SIGNUP}                  id=signin2
${LINK_LOGOUT}                  id=logout2
${LBL_WELCOME_USER}             id=nameofuser
${INPUT_SIGN_USERNAME}          id=sign-username
${INPUT_SIGN_PASSWORD}          id=sign-password
${BTN_SIGNUP_SUBMIT}            xpath=//button[@onclick='register()']
${INPUT_LOGIN_USERNAME}         id=loginusername
${INPUT_LOGIN_PASSWORD}         id=loginpassword
${BTN_LOGIN_SUBMIT}             xpath=//button[@onclick='logIn()']
${CAT_PHONES}                   xpath=//a[normalize-space()='Phones']
${CAT_LAPTOPS}                  xpath=//a[normalize-space()='Laptops']
${CAT_MONITORS}                 xpath=//a[normalize-space()='Monitors']
${PRODUCT_CARDS}                css=.card
${BTN_ADD_TO_CART}              xpath=//a[normalize-space()='Add to cart']
${CART_TABLE_BODY}              id=tbodyid
${CART_ROWS}                    css=#tbodyid tr
${BTN_PLACE_ORDER}              xpath=//button[normalize-space()='Place Order']
${INPUT_ORDER_NAME}             id=name
${INPUT_ORDER_COUNTRY}          id=country
${INPUT_ORDER_CITY}             id=city
${INPUT_ORDER_CARD}             id=card
${INPUT_ORDER_MONTH}            id=month
${INPUT_ORDER_YEAR}             id=year
${BTN_PURCHASE}                 xpath=//button[normalize-space()='Purchase']
${MSG_PURCHASE_CONFIRM}         xpath=//h2[normalize-space()='Thank you for your purchase!']
${BTN_OK_CONFIRM}               xpath=//button[normalize-space()='OK']
