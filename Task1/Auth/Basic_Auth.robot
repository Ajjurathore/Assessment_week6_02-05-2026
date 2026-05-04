# Three types of authentication token
# Basic
# Bearer Token :- Api Server which will send token that will be used for authorization
# OAuth 2.0 :- There are two servers involved with extra added security similar to two factor authentication

*** Settings ***
Library  RequestsLibrary
Library  Collections

*** Variables ***
${BASE_URL}  https://restful-booker.herokuapp.com

# Session ends when all the test cases gets over in that particular file
# We dont use Get bcoz we have to pass the endpoints again and again
*** Test Cases ***
Get all Bookings
    ${auth}  Create List  admin  password123
    Create Session  bookingapi  ${BASE_URL}  verify=True

    ${response}  Get On Session  bookingapi  /booking

    Should Be Equal As Integers    ${response.status_code}  200

    ${body}  Set Variable  ${response.json()}
    Log To Console  ${body}
    
Step2 Use Token
    ${header}    Create Dictionary    Authorization = Bearer    ${JWT_TOKEN}
    
    Create Session    shopperapi    ${BASE_URL}    headers = ${header}    verify = False
    
    ${response}    Get On Session    shopperapi    /shoppers/${shopper_id}/carts

    Log To Console    ${response.status_code}
    Log To Console    ${response.json()}