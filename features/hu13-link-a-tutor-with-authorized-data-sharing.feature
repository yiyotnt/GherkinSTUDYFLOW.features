@HU13
Feature: Link a tutor with authorized data sharing

  Scenario: View the unlinked state
    Given a student has no linked tutor
    When the student opens tutor linking in Settings
    Then StudyFlow displays "Sin tutor vinculado", the invitation code field and "Revisar código"

  Scenario: Link a tutor and grant selected permissions
    Given a student has a valid tutor code
    When the student enters the code and selects "Revisar código"
    And reviews the tutor name and selects which data to share
    And selects "Aceptar vinculación"
    Then StudyFlow displays the linked tutor and the unlink option
    And adds the student to the tutor dashboard
    And allows the tutor to view only authorized data

  Scenario Outline: Reject an unusable code
    Given an unlinked student enters an "<status>" code
    When the student selects "Revisar código"
    Then StudyFlow displays "El código es inválido o ha vencido"
    And retains the "Sin tutor vinculado" state

    Examples:
      | status  |
      | invalid |
      | expired |

  Scenario: Revoke tutor access
    Given a student has a linked tutor who can view authorized data
    When the student selects "Desvincular tutor" and completes unlinking
    Then StudyFlow removes that link
    And the tutor can no longer access the student's data
