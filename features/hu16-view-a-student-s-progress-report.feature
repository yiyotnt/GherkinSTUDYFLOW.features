@HU16
Feature: View a student's progress report

  Scenario: Consult a student report
    Given Valeria is assigned to a tutor and has shared information for the first week of November
    When the tutor selects Valeria and that period in Reports
    Then StudyFlow displays Valeria's name and the selected period
    And shows completed activities, overdue activities, completed study sessions and fulfilled agreements calculated only from shared data for that period

  Scenario: Update report selection
    Given a tutor is viewing a report and another assigned student has shared data for a different period
    When the tutor changes the student and period
    Then StudyFlow updates the name, period and all four indicators to match the new selection

  Scenario: Handle a period without shared data
    Given a tutor is viewing Valeria's report
    When the tutor selects a period without shared information
    Then StudyFlow displays "No hay datos compartidos para el periodo seleccionado"
