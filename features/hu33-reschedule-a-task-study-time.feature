@HU33
Feature: Reschedule a task study time

  Scenario: Reschedule into a suggested free time
    Given an incomplete task's scheduled study time has passed
    When the student opens its details and selects "Reprogramar"
    And chooses a suggested free time and confirms
    Then StudyFlow updates the task detail and weekly calendar
    And records the previous and new times in the task history
    And preserves the original due date

  Scenario: Reject an occupied study time
    Given a student has a class on Friday from 10:00 to 12:00 and an incomplete task whose planned study time has passed
    When the student chooses Friday at 11:00 to reschedule
    Then StudyFlow displays a conflict and requests another time before confirmation

  Scenario: Reschedule an overdue task
    Given a task is incomplete and its due date has passed
    When the student selects another available study time and confirms
    Then StudyFlow updates the calendar and task history
    And preserves the original due date and "Vencida" status
