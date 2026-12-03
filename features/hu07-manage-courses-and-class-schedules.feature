@HU07
Feature: Manage courses and class schedules

  Scenario: Register a course
    Given a signed-in student is in Courses
    When the student enters the course name, class days, start and end times and saves
    Then StudyFlow saves the course
    And displays it in the weekly academic schedule

  Scenario: Edit a course
    Given a student has a registered course
    When the student changes its class days or times and saves
    Then StudyFlow updates the course in the weekly schedule

  Scenario: Delete a course
    Given a student has a registered course
    When the student deletes the course
    Then StudyFlow removes the course from the registered courses and weekly schedule

  Scenario: Detect overlapping classes
    Given a student has a course scheduled on Monday from 09:00 to 11:00
    When the student attempts to register another course on Monday from 10:00 to 12:00
    Then StudyFlow displays a schedule conflict warning
