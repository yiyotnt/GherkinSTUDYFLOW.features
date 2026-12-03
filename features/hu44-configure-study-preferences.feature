@HU44
Feature: Configure study preferences

  Scenario: Save study preferences
    Given a student opens Study Preferences with activity order and session duration selectors
    When the student selects "Fecha de entrega" and "45 minutos"
    And selects "Guardar preferencias"
    Then StudyFlow confirms the save
    And orders the activity list by due date
    And proposes 45 minutes as the initial duration when creating a study session

  Scenario: Preserve study preferences
    Given a student has saved activity order and session duration preferences
    When the student returns to Settings
    Then StudyFlow displays the previously saved choices
