@HU50
Feature: Use concentration mode for study sessions

  Scenario: Complete a timed focus session
    Given a student wants to start a concentration session
    When the student selects a duration and starts the timer
    Then StudyFlow runs the timer for the selected duration

  Scenario: Record a finished focus session
    Given a concentration timer is running for the selected duration
    When the timer reaches the end of that duration
    Then StudyFlow indicates that the session has ended
    And records the completed session
