@HU34
Feature: Organize academic materials

  Scenario Outline: Register an academic material
    Given a student has a registered course and is in Resources
    When the student selects the course and enters a title
    And adds a permitted "<resource>" and saves
    Then StudyFlow confirms the save
    And lists the material with its title, course and resource type

    Examples:
      | resource |
      | file     |
      | link     |

  Scenario: Filter and open saved materials
    Given a student has files and links stored for different courses
    When the student selects one course in the filter
    Then StudyFlow displays only materials for that course
    And allows downloading its files and opening its links

  Scenario Outline: Reject invalid resources
    Given a student is entering a material and has provided the other required details
    When the student attempts to save with "<problem>"
    Then StudyFlow explains the issue and retains the entered data
    And prevents the invalid material from being saved

    Examples:
      | problem                                     |
      | a file exceeding the displayed maximum size |
      | a file in a disallowed format               |
      | a missing required field                    |
      | an invalid resource link                    |

  Scenario: Display file restrictions
    Given a student opens the material registration form
    When the student views the file attachment control
    Then StudyFlow displays the accepted file formats and maximum size

  Scenario: Preserve academic materials
    Given a student has saved materials
    When the student leaves and later returns to Resources
    Then StudyFlow displays the previously saved materials
