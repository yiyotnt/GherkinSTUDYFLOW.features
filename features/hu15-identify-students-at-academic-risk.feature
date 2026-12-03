@HU15
Feature: Identify students at academic risk

  Scenario Outline: Display and filter academic risk levels
    Given a tutor has assigned students classified as high, medium and low risk
    When the tutor selects the "<level>" risk filter
    Then StudyFlow displays only assigned students matching the selected risk level
    And shows their visual risk indicators

    Examples:
      | level  |
      | high   |
      | medium |
      | low    |

  Scenario: Inspect risk causes
    Given an assigned student has a risk classification based on recorded academic indicators
    When the tutor selects the student's risk indicator
    Then StudyFlow displays the specific recorded causes of the classification, such as overdue activities, low performance or absences

  Scenario: Filter by warning reason
    Given assigned students have different recorded warning reasons
    When the tutor filters by overdue activities
    Then StudyFlow displays only assigned students matching that warning reason

  Scenario: Restrict monitoring to assigned students
    Given a tutor has assigned students and other students exist outside that assignment
    When the tutor opens or filters the monitoring list
    Then StudyFlow displays only students assigned to that tutor
