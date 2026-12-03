@HU45
Feature: Configure notification quiet hours

  Scenario: Hold and group notifications during quiet hours
    Given a student has configured quiet hours from 22:00 to 07:00 on the applicable days
    When a reminder and an alert are generated during quiet hours at 23:00
    Then StudyFlow does not display them during quiet hours
    And groups and displays the held notifications at 07:00

  Scenario: Respect selected quiet days
    Given a student has quiet hours enabled only on selected days
    When a reminder is generated during the same time range on a nonselected day
    Then StudyFlow displays the reminder immediately

  Scenario: Disable quiet hours
    Given a student has disabled quiet hours
    When a reminder is generated during the former quiet time
    Then StudyFlow displays the reminder immediately
