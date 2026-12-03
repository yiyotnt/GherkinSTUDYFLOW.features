@HU46
Feature: Manage tutor notification preferences

  Scenario Outline: Disable an individual notification category
    Given a tutor has enabled tutoring request, new message and agreement deadline notifications
    When the tutor disables only "<category>" and saves
    Then StudyFlow confirms the update
    And suppresses new alerts in the disabled category
    And continues alerts in the other enabled categories
    And keeps the underlying records accessible in their respective sections

    Examples:
      | category                     |
      | tutoring requests            |
      | new messages                 |
      | upcoming agreement deadlines |

  Scenario: Persist notification settings
    Given a tutor has saved agreement deadline notifications as disabled
    When the tutor signs out and signs in again
    And opens Notifications in Settings
    Then StudyFlow displays the saved preferences and continues applying them to new alerts
