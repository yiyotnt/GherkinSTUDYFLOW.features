@HU51
Feature: View concentration by time of day

  Scenario Outline: Record concentration level
    Given a student has completed a study session starting at 09:00
    When the student records the start time and selects "<level>" concentration
    Then StudyFlow saves the level and groups the record under "Mañana"

    Examples:
      | level |
      | Baja  |
      | Media |
      | Alta  |

  Scenario: Display predominant levels and empty time bands
    Given the selected week has two high and one medium concentration sessions in the morning, one low session in the afternoon and no evening sessions
    When the student opens Concentration by time in Progress
    Then StudyFlow displays "Alta" in "Mañana", "Baja" in "Tarde" and "Sin registros" in "Noche"

  Scenario: Handle tied concentration levels
    Given the selected week has equal highest counts for two concentration levels in the same time band
    When the student opens Concentration by time
    Then StudyFlow displays "Sin nivel predominante" for that band

  Scenario: Plan another session
    Given a student has identified a preferred concentration time band
    When the student selects "Planificar en Calendario"
    Then StudyFlow opens the calendar where the student can select a time and schedule a new session
