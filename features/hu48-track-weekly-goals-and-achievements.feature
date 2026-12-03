@HU48
Feature: Track weekly goals and achievements

  Scenario Outline: Configure a weekly goal
    Given a student opens Weekly Goal in Progress
    When the student selects "<metric>" and sets a target quantity
    Then StudyFlow displays the selected metric, weekly progress, target and remaining amount

    Examples:
      | metric                   |
      | completed activities     |
      | completed study sessions |

  Scenario: View a goal in progress
    Given a student has a weekly goal of eight activities and has completed six
    When the student opens Weekly Goal
    Then StudyFlow displays "6 de 8 actividades completadas" and "Te faltan 2 para alcanzar tu meta"

  Scenario: Reach the activity goal
    Given a student has completed seven of eight target activities within the week
    When the student completes the eighth activity
    Then StudyFlow updates the progress
    And displays "Meta alcanzada"
    And records an achievement visible in Progress

  Scenario: Reach a study session goal
    Given a student has a weekly target of three completed study sessions and has recorded two
    When the student records the third completed session
    Then StudyFlow displays the achieved goal and records the achievement in Progress

  Scenario: Close an unfinished goal
    Given the week has ended with six of eight target activities completed
    When the student views that week's result
    Then StudyFlow retains the six-of-eight result without penalties
    And offers "Ajustar meta" for the next week
