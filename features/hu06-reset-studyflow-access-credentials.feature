@HU06
Feature: Reset StudyFlow access credentials

  Scenario: Reset a password successfully
    Given a registered student or tutor has forgotten the password
    When the user selects the reset option on the sign-in form
    And submits the registered email
    And opens the temporary verification link sent to that email
    And submits matching passwords meeting the minimum security requirements
    Then StudyFlow saves the new password
    And allows the user to sign in using the new credentials

  Scenario: Reject an expired verification link
    Given a user has received a password reset link that has expired
    When the user attempts to use the link
    Then StudyFlow prevents the password change
    And offers the option to request a new link

  Scenario Outline: Reject invalid new passwords
    Given a user has opened a valid password reset link
    When the user submits "<problem>"
    Then StudyFlow does not save the new password
    And indicates that the password must be corrected

    Examples:
      | problem                                            |
      | nonmatching passwords                              |
      | a password below the minimum security requirements |
