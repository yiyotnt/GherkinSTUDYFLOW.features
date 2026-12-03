@HU09
Feature: Prioritize academic activities

  Scenario Outline: Sort pending activities using the selected criterion
    Given the pending list contains "Evaluación Final" of high importance due in three days and "Tarea 1" of medium importance due tomorrow
    When the student selects "<option>" in the sorting dropdown
    Then StudyFlow displays "<first>" first

    Examples:
      | option                         | first            |
      | Fecha de entrega (más cercana) | Tarea 1          |
      | Importancia (alta a baja)      | Evaluación Final |
      | Fecha de entrega (más lejana)  | Evaluación Final |

  Scenario: Sort by highest priority
    Given two pending activities have the same importance but different due dates
    When the student selects "Mayor prioridad"
    Then StudyFlow displays the activity due sooner first

  Scenario: Break an importance tie by due date
    Given two pending activities have the same importance and different deadlines
    When the student selects "Importancia (alta a baja)"
    Then StudyFlow displays the activity with the nearest deadline first

  Scenario: Remove completed activities from priorities
    Given a pending activity appears in the priority list
    When the student marks it as completed
    Then StudyFlow automatically removes it from the priority view
    And only pending activities remain visible
