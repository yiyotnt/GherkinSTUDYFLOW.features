@HU24
Feature: Record tutoring agreements

  Scenario: Save agreements from a completed session
    Given a completed tutoring session has agreed actions
    When the tutor enters each action, selects its responsible person and sets its target date
    And saves the agreements
    Then StudyFlow links each agreement to the session with status "Pendiente"
    And both tutor and student can view the action, responsible person, date and status

  Scenario Outline: Reject an incomplete agreement
    Given a tutor is recording an agreement in a completed session
    When the tutor attempts to save without "<field>"
    Then StudyFlow identifies the required field
    And preserves entered data and does not save the incomplete agreement

    Examples:
      | field                  |
      | the action             |
      | the responsible person |
      | the target date        |
