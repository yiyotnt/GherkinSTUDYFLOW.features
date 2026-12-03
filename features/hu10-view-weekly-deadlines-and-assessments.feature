@HU10
Feature: View weekly deadlines and assessments

  Scenario: View weekly commitments
    Given a student has a task due Tuesday and an assessment due Thursday
    When the student opens the corresponding week in Calendarios
    Then StudyFlow displays each activity on its registered date with its name, course and type

  Scenario: Reflect a changed due date
    Given a task appears on Tuesday in Calendarios
    When the student changes its due date to Friday in Tareas
    Then StudyFlow displays the task on Friday instead of Tuesday

  Scenario: Navigate between weeks
    Given a student is viewing the current week and has activities registered for next week
    When the student navigates to the next week
    Then StudyFlow displays the tasks and assessments registered for that week
