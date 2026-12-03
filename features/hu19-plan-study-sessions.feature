@HU19
Feature: Plan study sessions

  Scenario: Schedule a study session
    Given a signed-in student has registered courses
    When the student selects a course or activity and enters the date, start time and estimated duration
    And saves the session
    Then StudyFlow displays the saved session in the weekly plan distinctly from classes

  Scenario: Reschedule a study session
    Given a student has a scheduled study session
    When the student changes its date or time and saves
    Then StudyFlow updates the session in the weekly plan

  Scenario: Delete a study session
    Given a student has a scheduled study session
    When the student deletes the session
    Then StudyFlow removes it from the weekly plan

  Scenario Outline: Warn about overlapping commitments
    Given a student has a registered "<commitment>" from 10:00 to 12:00 on Friday
    When the student attempts to schedule a study session for Friday at 11:00
    Then StudyFlow warns about the overlap so the student can choose another time

    Examples:
      | commitment    |
      | class         |
      | study session |
