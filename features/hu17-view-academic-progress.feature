@HU17
Feature: View academic progress

  Scenario: View current academic progress
    Given a student has completed activities during the current academic term
    When the student opens Progress
    Then StudyFlow shows current completion and study consistency indicators based on the saved progress

  Scenario: Update progress automatically
    Given a student has a registered pending activity
    When the student marks the activity as completed
    Then StudyFlow immediately updates the associated progress and consistency indicators

  Scenario: Update progress when registering activities
    Given a student has existing academic progress
    When the student registers a new activity
    Then StudyFlow recalculates the relevant progress indicators

  Scenario: View initial progress
    Given a student has no completed activities in the current term
    When the student opens Progress
    Then StudyFlow displays zero progress and a motivational message

  Scenario: Preserve progress
    Given a student has saved progress indicators
    When the student leaves and returns to Progress
    Then StudyFlow displays the previously saved progress
