@HU38
Feature: Close and archive an academic term

  Scenario: Confirm academic term closure
    Given a student has an active term with courses, tasks, assessments and reminders
    When the student opens the term card and selects "Cerrar ciclo"
    And selects "Confirmar cierre" in the confirmation
    Then StudyFlow archives the term records
    And removes them from the main dashboard and reminders
    And leaves the dashboard ready for a new term

  Scenario: Cancel academic term closure
    Given a student has an active term and the closure confirmation is open
    When the student selects "Cancelar"
    Then StudyFlow retains the active term, courses, activities and reminders

  Scenario: View archived term records
    Given a student has a closed academic term
    When the student selects "Ver archivo"
    Then StudyFlow displays archived courses, tasks and assessments in read-only mode
    And preserves records for progress history
