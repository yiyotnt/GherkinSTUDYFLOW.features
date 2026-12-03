@HU40
Feature: View student tutorials

  Scenario Outline: Open a student guide
    Given a student opens Help or Tutorial
    When the student selects the guide for "<topic>"
    Then StudyFlow displays the guide title, objective and ordered instructions

    Examples:
      | topic                        |
      | registering a task           |
      | planning a study session     |
      | reviewing progress           |
      | sending a message to a tutor |

  Scenario: Read task registration instructions
    Given a student needs help registering a task
    When the student opens the task registration guide
    Then StudyFlow displays the steps to select a course, complete the details and save the activity

  Scenario: Switch and revisit guides
    Given a student is reading the task registration guide
    When the student selects "Volver a las guías" and opens the tutor messaging guide
    And later returns to the task guide
    Then StudyFlow displays the selected guide each time
    And keeps previously visited guides available
