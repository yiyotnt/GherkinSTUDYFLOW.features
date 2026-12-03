@HU25
Feature: View tutoring agreements as a student

  Scenario: View recorded agreements
    Given a tutor has recorded agreements for the student during a session
    When the student opens Agreements in Tutoría
    Then StudyFlow displays the description, deadline, status and corresponding session for each agreement

  Scenario: Filter pending commitments
    Given a student has pending and fulfilled agreements
    When the student selects "Pendientes"
    Then StudyFlow displays only pending agreements

  Scenario: View an empty agreement list
    Given a student has no recorded tutoring agreements
    When the student opens Agreements
    Then StudyFlow displays "Aún no tienes acuerdos de tutoría registrados"
