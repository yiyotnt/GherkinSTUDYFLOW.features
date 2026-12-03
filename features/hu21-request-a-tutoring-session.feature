@HU21
Feature: Request a tutoring session

  Scenario: Submit a tutoring request
    Given a student is linked to a tutor with available times
    When the student selects a free time and enters the consultation reason
    Then StudyFlow shows the tutor, date, time and reason for review

  Scenario: Confirm a tutoring request
    Given a linked student has reviewed a valid available time and consultation reason
    When the student confirms the request
    Then StudyFlow registers it as "Pendiente de confirmación"
    And shows a submission confirmation and lists the request in Tutoría

  Scenario: Handle an unavailable time
    Given a student has selected a tutoring time and entered a reason
    When the student submits after the time becomes unavailable
    Then StudyFlow explains that the time is unavailable
    And allows choosing another time without losing the reason

  Scenario: Prevent duplicate requests
    Given a student has already submitted a request for a time block
    When the student attempts another request for the same time
    Then StudyFlow prevents the duplicate request

  Scenario Outline: Consult the tutor response
    Given a tutor has "<response>" a student's request
    When the student opens the request list in Tutoría
    Then StudyFlow displays the updated "<status>" status

    Examples:
      | response | status   |
      | accepted | accepted |
      | rejected | rejected |

  Scenario: View confirmed session details
    Given a tutor has accepted a student's request
    When the student opens the accepted request
    Then StudyFlow displays the confirmed session details
