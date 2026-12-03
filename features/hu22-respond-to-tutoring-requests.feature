@HU22
Feature: Respond to tutoring requests

  Scenario: Confirm a pending request
    Given a tutor has a pending request for a future time block
    When the tutor reviews the student's name, time, reason and status
    And confirms the request
    Then StudyFlow reserves the block
    And the student can view the session as "Confirmada"

  Scenario: Reject a pending request
    Given a tutor has a pending request for a future time block
    When the tutor rejects the request
    Then StudyFlow displays "Rechazada" to the student
    And releases the original block

  Scenario: Propose a different time
    Given a tutor has a pending request for a future block and another available future block
    When the tutor selects the alternative time and sends a proposal
    Then StudyFlow releases the original block
    And reserves the proposed block while awaiting the student's response
    And the student can view the new date and time and accept or reject it

  Scenario: Accept the proposed time
    Given a student has received a proposed alternative tutoring time
    When the student accepts the proposal
    Then StudyFlow confirms the session at the new time

  Scenario: Reject the proposed time
    Given a student has received a proposal for a future block
    When the student rejects the proposal
    Then StudyFlow releases the proposed block so it becomes available again
