@HU12
Feature: Share and renew tutor linking codes

  Scenario: Share a valid code
    Given a tutor has a valid linking code in Settings and Valeria already has another linked tutor
    When the tutor views the code and expiration date
    And selects "Copiar código"
    And shares it with Valeria, who enters it and confirms the displayed tutor identity
    Then StudyFlow confirms the copy operation
    And lists the new tutor in Valeria's "Mis tutores" without replacing her existing tutor

  Scenario: Renew a code before expiration
    Given a tutor has a valid code already used by linked students
    When the tutor selects "Renovar código"
    Then StudyFlow generates a new valid code
    And invalidates the previous code for new links
    And preserves existing links

  Scenario: Automatically replace an expired code
    Given the tutor's linking code has expired
    When the tutor opens the linking code section
    Then StudyFlow displays a new valid code and expiration date
    And allows the tutor to copy it

  Scenario Outline: Reject an obsolete linking code
    Given a student has a code that is "<status>"
    When the student attempts to use it to link a tutor
    Then StudyFlow informs the student to request the current code from the tutor
    And no new link is created

    Examples:
      | status              |
      | expired             |
      | replaced by renewal |
