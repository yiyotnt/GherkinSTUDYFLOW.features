@HU08
Feature: Register tasks and assessments

  Scenario Outline: Register an academic activity
    Given a student has at least one registered course
    When the student selects a course and the "<type>" activity type
    And enters a title and due date and saves
    Then StudyFlow displays the activity in the selected course with its title, type and due date
    And sets its status to "Pendiente"

    Examples:
      | type       |
      | task       |
      | assessment |

  Scenario: Complete an activity
    Given a student has a task or assessment with status "Pendiente"
    When the student marks the activity as completed
    Then StudyFlow changes its status to "Completada"

  Scenario: Keep uncompleted activities pending
    Given a student has registered an academic activity
    When the student views the activity without marking it completed
    Then StudyFlow continues to show it as pending while its deadline is still valid
