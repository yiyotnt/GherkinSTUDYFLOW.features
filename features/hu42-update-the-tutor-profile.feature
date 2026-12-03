@HU42
Feature: Update the tutor profile

  Scenario Outline: Save tutor profile changes
    Given a tutor opens My Profile in Settings and sees the saved photo and description
    When the tutor updates "<fields>" and selects "Guardar cambios"
    Then StudyFlow confirms the update
    And assigned students can view the saved changes in the tutor profile

    Examples:
      | fields                     |
      | the photo                  |
      | the description            |
      | both photo and description |

  Scenario: Cancel profile changes
    Given a tutor has changed the photo or description without saving
    When the tutor selects "Cancelar"
    Then StudyFlow discards the unsaved changes and displays the last saved profile information
