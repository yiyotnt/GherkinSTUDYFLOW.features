@HU41
Feature: View tutor tutorials

  Scenario Outline: Open a tutor guide
    Given a tutor opens Help or Tutorial
    When the tutor selects the guide for "<topic>"
    Then StudyFlow displays the guide title, objective and ordered instructions

    Examples:
      | topic                  |
      | managing availability  |
      | recording agreements   |
      | tracking agreements    |
      | recommending resources |
      | viewing reports        |

  Scenario: Read availability instructions
    Given a tutor wants to publish available times
    When the tutor opens the availability guide
    Then StudyFlow displays the steps for publishing an available block

  Scenario: Switch and revisit tutor guides
    Given a tutor is reading the availability guide
    When the tutor returns to the guide list and opens the reports guide
    And later returns to the availability guide
    Then StudyFlow displays the instructions for each selected topic and keeps both guides available
