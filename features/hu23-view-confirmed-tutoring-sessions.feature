@HU23
Feature: View confirmed tutoring sessions

  Scenario: View the weekly agenda
    Given a tutor has confirmed a tutoring session for Wednesday
    When the tutor opens the agenda for that week in Tutoría
    Then StudyFlow displays the confirmed session on Wednesday with the student name and time

  Scenario: Navigate to the next week
    Given a tutor has a confirmed session next week
    When the tutor navigates to that week
    Then StudyFlow displays the session on the agreed date and time

  Scenario: View a week without confirmed sessions
    Given a tutor has pending requests but no confirmed sessions in the selected week
    When the tutor opens the agenda for that week
    Then StudyFlow displays "No tienes tutorías confirmadas para esta semana"
