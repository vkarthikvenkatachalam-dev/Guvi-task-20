*** Settings ***
Resource   ../resources/commons.robot
Library    ../libraries/wrapper_setup.py

*** Variables ***

${Username_xpath}  (//input[@id="user-name"])
${Password_xpath}  (//input[@name="password"])
${login_button}    (//input[@type="submit"])
${item1_xpath}     (//button[@id="add-to-cart-sauce-labs-backpack"])
${item2_xpath}     (//button[@id="add-to-cart-sauce-labs-bike-light"])
${cart_icon_xpath}    (//a[@class="shopping_cart_link"])
${Checkout_button_xpath}    //button[@id="checkout"]
${First_name_xpath}     //input[@id="first-name"]
${Last_name_xpath}      //input[@id="last-name"]
${Postal_code_xpath}    //input[@id="postal-code"]
${Continue_button_xpath}    //input[@id="continue"]
${Finish_button_xpath}      //button[@id="finish"


*** Keywords ***
User login
     [Arguments]   ${username}    ${pass}
     Enter Text    xpath    ${Username_xpath}    Username field    ${username}
     Enter Text    xpath    ${Password_xpath}    Password filed    ${pass}
     Click Element  xpath   ${login_button}      login button


*** Test Cases ***
Valid login
    Open Application
    User login    standard_user    secret_sauce
    click_element    xpath    ${Item_1_xpath}    Backpack Add Button
    click_element    xpath    ${Item_2_xpath}    Bike Light Add Button
    click_element    xpath    ${Cart_icon_xpath}    Cart Icon
    click_element    xpath    ${Checkout_button_xpath}    Checkout Button
    enter_text       xpath    ${First_name_xpath}    First Name Field    Karthik
    enter_text       xpath    ${Last_name_xpath}     Last Name Field     teek
    enter_text       xpath    ${Postal_code_xpath}   Postal Code Field   12345
    click_element    xpath    ${Continue_button_xpath}    Continue Button
    click_element    xpath    ${Finish_button_xpath}      Finish Button
    Close Application



