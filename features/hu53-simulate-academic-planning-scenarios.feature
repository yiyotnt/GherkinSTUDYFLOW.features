@HU53
Feature: Simulate academic planning scenarios

  Scenario: Create and compare a temporary weekly plan
    Given a student has several activities and study sessions in the real weekly calendar
    When the student creates a simulation and rearranges sessions and activities
    Then StudyFlow displays the simulated plan and compares its time distribution with the original
    And preserves the real calendar unchanged

  Scenario: Apply a simulated plan
    Given a student has reviewed a simulated weekly plan
    When the student chooses to apply the simulation
    Then StudyFlow updates the real calendar with the selected simulated arrangement

  Scenario: Discard a simulated plan
    Given a student has rearranged sessions in a temporary simulation
    When the student chooses to discard it
    Then StudyFlow removes the temporary arrangement and preserves the original real calendar
