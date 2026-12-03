@HU47
Feature: Enable two-step access verification

  Scenario: Enable and preserve two-step verification
    Given a student opens the Account Security card
    When the student enables two-step verification and returns to Settings
    Then StudyFlow saves and displays the enabled state

  Scenario: Verify access from a new device
    Given a student has enabled two-step verification
    When the student signs in from a new device using valid credentials
    And enters the valid single-use code sent to the registered email
    Then StudyFlow grants access after verifying the code

  Scenario Outline: Reject unusable verification codes
    Given a student is prompted for a time-limited verification code
    When the student enters an "<status>" code
    Then StudyFlow blocks access
    And displays "Enviar un nuevo código"

    Examples:
      | status       |
      | incorrect    |
      | expired      |
      | already used |
