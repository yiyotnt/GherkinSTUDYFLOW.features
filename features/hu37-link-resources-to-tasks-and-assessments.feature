@HU37
Feature: Link resources to tasks and assessments

  Scenario Outline: Link saved course materials
    Given a student has files and links in Resources for Base de Datos and another course
    When the student opens a Base de Datos "<activity>" and selects "Vincular desde Recursos"
    And chooses one or more displayed resources
    Then StudyFlow offers only resources for Base de Datos
    And displays the selected materials in "Materiales vinculados" and allows opening them

    Examples:
      | activity   |
      | task       |
      | assessment |

  Scenario: Remove only one resource link
    Given a guide is linked to two activities in the same course
    When the student selects "Quitar vínculo" for one activity
    Then StudyFlow removes the guide from that activity
    And preserves the guide in Resources and the other activity

  Scenario: Handle a course without materials
    Given the course of an activity has no saved resources
    When the student selects "Vincular desde Recursos"
    Then StudyFlow displays "Aún no tienes recursos para este curso"
    And offers access to Resources
