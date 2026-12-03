@HU05
Feature: Sign in according to user profile

  Scenario Outline: Authenticate and redirect to the correct workspace
    Given a registered "<role>" is on the sign-in screen
    When the user enters the correct email and password
    Then StudyFlow authenticates the user and automatically identifies the role
    And redirects the user to the "<workspace>" workspace

    Examples:
      | role    | workspace             |
      | student | academic organization |
      | tutor   | student monitoring    |

  Scenario Outline: Reject invalid credentials
    Given a user is on the sign-in screen
    When the user submits "<credentials>"
    Then StudyFlow displays an invalid credentials message
    And keeps the user on the sign-in screen without granting access

    Examples:
      | credentials        |
      | an incorrect email |
      | a wrong password   |
