@HU14
Feature: View assigned students

  Scenario: View the student monitoring dashboard
    Given a signed-in tutor has assigned students
    When the tutor opens academic monitoring
    Then StudyFlow displays the complete list of assigned students with available progress, consistency and academic status metrics

  Scenario: Open student details
    Given a tutor is viewing the monitoring dashboard
    When the tutor selects an assigned student
    Then StudyFlow opens the selected student's academic details within the information available to the tutor

  Scenario: Handle a tutor without assigned students
    Given a tutor has no assigned students
    When the tutor opens the monitoring dashboard
    Then StudyFlow displays an informational message that no students are currently assigned
