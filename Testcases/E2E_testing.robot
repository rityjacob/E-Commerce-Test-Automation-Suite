*** Settings ***
Documentation     End to End testing of the E-Commerce website
Resource          ../Resources/resources.robot
Test Setup       Open Website

*** Test Cases ***
Open Website and Login
    Open Website
    Login

Add Products to Cart
    Open Website
    Login
    Add Products


Checkout and Complete Purchase
    Open Website
    Login
    Add Products
    Checkout