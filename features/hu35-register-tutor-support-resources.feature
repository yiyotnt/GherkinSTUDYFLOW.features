@HU35
Feature: Register tutor support resources

  Scenario Outline: Register a support resource
    Given a tutor is in Resources with a valid support link
    When the tutor enters the title, link and description
    And selects "<category>" and saves
    Then StudyFlow lists the resource with its title, description and category
    And allows opening the saved link

    Examples:
      | category           |
      | Planificación      |
      | Priorización       |
      | Hábitos de estudio |

  Scenario Outline: Reject invalid support resource data
    Given a tutor is registering a resource
    When the tutor submits with "<problem>"
    Then StudyFlow identifies the field to correct
    And retains other entered data and does not save the invalid resource

    Examples:
      | problem                  |
      | an invalid link          |
      | a missing required field |

  Scenario: Filter and clear resource categories
    Given a tutor has resources in different categories
    When the tutor filters by "Hábitos de estudio"
    Then StudyFlow displays only resources in that category

  Scenario: Restore the full resource list
    Given a tutor has filtered resources by category
    When the tutor clears the filter
    Then StudyFlow restores the complete resource list
