@HU30
Feature: Identify courses requiring attention

  Scenario: Display course counters and attention label
    Given Base de Datos has two pending activities and one overdue activity while all other courses have no overdue activities
    When the student opens My Courses
    Then StudyFlow displays two pending and one overdue activity for Base de Datos
    And highlights it with "Requiere atención"

  Scenario: Update counters after completion
    Given Base de Datos has two pending activities and one overdue activity and no other course has overdue activities
    When the student completes the overdue activity
    Then StudyFlow displays two pending and zero overdue activities
    And removes the attention label

  Scenario: Highlight courses tied for highest overdue count
    Given two courses share the highest positive number of overdue activities
    When the student opens My Courses
    Then StudyFlow highlights both courses with "Requiere atención"

  Scenario: Do not highlight courses without overdue activities
    Given no course has overdue activities
    When the student opens My Courses
    Then StudyFlow displays no attention label

  Scenario: Update counters after registration or deadline
    Given a student has a course with no overdue activities
    When the student registers an incomplete activity with a future deadline
    And the deadline subsequently passes without completion
    Then StudyFlow first increases the pending count
    And moves the activity into the overdue count when its deadline passes
    And updates the attention label

  Scenario: Open filtered course activities
    Given a student is viewing My Courses
    When the student selects "Ver tareas" on the Base de Datos card
    Then StudyFlow opens Tasks and Assessments with Base de Datos selected in the course filter
