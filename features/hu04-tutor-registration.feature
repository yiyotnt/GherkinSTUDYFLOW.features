@HU04
Feature: Tutor registration

  Scenario: Register a tutor with valid details
    Given an unregistered tutor has opened the registration form
    When the user selects the tutor profile
    And enters the required name, valid unused email and matching passwords
    And confirms registration
    Then StudyFlow creates an account with the tutor role

  Scenario Outline: Reject invalid tutor registration
    Given the registration form is set to the tutor profile
    When the user submits the form with "<problem>" and other details valid
    Then StudyFlow displays the corresponding error and requests correction
    And no tutor account is created

    Examples:
      | problem                          |
      | a required field left blank      |
      | an invalid email format          |
      | an already registered email      |
      | a password confirmation mismatch |
