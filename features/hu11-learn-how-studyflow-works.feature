@HU11
Feature: Learn how StudyFlow works

  Scenario Outline: Read landing page instructions on different devices
    Given a visitor opens the landing page on a "<device>"
    When the visitor reaches "Cómo funciona" and "Funcionalidades principales"
    Then StudyFlow presents usage steps and describes course management, task management and progress tracking
    And the content is readable without horizontal scrolling

    Examples:
      | device           |
      | mobile device    |
      | desktop computer |
