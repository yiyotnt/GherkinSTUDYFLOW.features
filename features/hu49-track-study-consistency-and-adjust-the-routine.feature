@HU49
Feature: Track study consistency and adjust the routine

  Scenario: Register a completed study session
    Given a signed-in student has a registered course
    When the student records a completed study session with its course, date and duration
    Then StudyFlow saves the session
    And marks the date as a study day in Progress

  Scenario: View weekly consistency
    Given a student has recorded study sessions on Monday and Wednesday of a selected week
    When the student opens that week in Progress
    Then StudyFlow marks Monday and Wednesday as study days

  Scenario: View a week without study sessions
    Given a student has no recorded sessions for a week
    When the student selects that week in Progress
    Then StudyFlow displays a message indicating that no sessions were recorded for that week

  Scenario: Open the same week for planning
    Given a student is viewing weekly study consistency in Progress
    When the student selects "Ver mi planificación"
    Then StudyFlow opens the same week in Calendarios
    And allows scheduling or rescheduling study sessions according to HU19
