@HU43
Feature: Personalize the academic dashboard

  Scenario: Select dashboard indicators
    Given a student can access dashboard personalization
    When the student selects which indicators and elements to display
    Then StudyFlow displays only the selected dashboard information

  Scenario: Preserve dashboard preferences
    Given a student has personalized the dashboard
    When the student signs out and signs back in
    Then StudyFlow restores the saved dashboard selection
