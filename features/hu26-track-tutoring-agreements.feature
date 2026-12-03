@HU26
Feature: Track tutoring agreements

  Scenario Outline: Update an agreement status
    Given an agreement is recorded with action, responsible person, target date and current status
    When the tutor changes its status to "<status>" and saves
    Then StudyFlow displays the updated status to both tutor and student in the tutoring detail

    Examples:
      | status      |
      | Pendiente   |
      | En progreso |
      | Completado  |

  Scenario: Record a partial progress observation
    Given a student has completed three of five agreed exercises
    When the tutor sets the agreement to "En progreso" and records that help is needed with the remaining two exercises
    Then StudyFlow displays the status and observation to both tutor and student in the tutoring detail
