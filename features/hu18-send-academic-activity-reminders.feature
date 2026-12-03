@HU18
Feature: Send academic activity reminders

  Scenario Outline: Notify an upcoming commitment
    Given a student has a pending "<activity>" with a scheduled reminder outside quiet hours
    When the reminder time arrives before the commitment
    Then StudyFlow sends a reminder containing its name, course and relevant date or time

    Examples:
      | activity      |
      | task          |
      | assessment    |
      | study session |

  Scenario: Update reminders after rescheduling
    Given an academic activity has a pending reminder
    When the student changes its due date or start time
    Then StudyFlow updates the pending reminder to reflect the new schedule

  Scenario Outline: Cancel unnecessary reminders
    Given a task has a pending reminder
    When the student "<action>" before the reminder time
    Then StudyFlow cancels the pending reminder

    Examples:
      | action             |
      | completes the task |
      | deletes the task   |

  Scenario: Respect quiet hours
    Given a student's quiet hours are active when an academic reminder becomes due
    When the reminder is generated
    Then StudyFlow does not display the reminder during quiet hours
    And retains it according to HU45
