@HU32
Feature: Break large tasks into subtasks

  Scenario: Add subtasks with their own dates
    Given a student is creating or editing a main task with a due date
    When the student adds named subtasks with dates no later than the main task deadline
    Then StudyFlow saves the subtasks under the main task

  Scenario: Show partial completion
    Given a main task has four incomplete subtasks
    When the student completes two subtasks independently
    Then StudyFlow displays 50 percent progress
    And the main task remains incomplete

  Scenario: Complete the main task
    Given a main task has four subtasks and three are completed
    When the student completes the final subtask
    Then StudyFlow displays 100 percent progress and marks the main task completed

  Scenario: Reject an out-of-range subtask date
    Given a main task has a due date
    When the student enters a subtask date later than that deadline
    Then StudyFlow warns about the invalid date and requests a valid date
