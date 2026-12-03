@HU29
Feature: View academic workload

  Scenario: Identify busy periods
    Given a student has tasks, assessments and study sessions distributed unevenly across the week
    When the student opens academic workload
    Then StudyFlow represents all scheduled commitments for each period
    And visually distinguishes periods with more commitments
