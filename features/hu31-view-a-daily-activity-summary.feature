@HU31
Feature: View a daily activity summary

  Scenario: View daily priorities
    Given a student has pending tasks, upcoming assessments and scheduled study sessions
    When the student enters StudyFlow during the day
    Then StudyFlow displays a daily summary of commitments requiring attention according to deadlines and priority

  Scenario: Remove completed work from the summary
    Given a pending activity appears in the daily summary
    When the student marks it as completed
    Then StudyFlow updates the summary and removes it from the pending list
