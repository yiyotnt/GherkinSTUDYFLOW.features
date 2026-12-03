@HU52
Feature: Warn about weekly overload and suggest redistribution

  Scenario: Warn about a week exceeding the configured limit
    Given a student has configured a weekly workload limit and has tasks, assessments and study sessions whose combined load exceeds it
    When the student consults the weekly workload
    Then StudyFlow displays an overload warning identifying the busiest days
    And suggests moving study sessions to days with lower load

  Scenario: Do not warn below the limit
    Given a student's calculated weekly load does not exceed the configured limit
    When the student consults the weekly workload
    Then StudyFlow does not display an overload warning for that week

  Scenario: Apply redistribution after confirmation
    Given a student has received a redistribution proposal
    When the student accepts and confirms the proposed change
    Then StudyFlow moves the proposed study sessions
    And updates the academic workload view

  Scenario: Preserve the plan before confirmation
    Given a student has received a redistribution proposal
    When the student reviews it without confirming the change
    Then StudyFlow preserves the original schedule
