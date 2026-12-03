@HU28
Feature: Send and view student messages as a tutor

  Scenario: Start a conversation
    Given Valeria is assigned to a tutor and has no conversation with that tutor
    When the tutor selects Valeria in Messages and sends a text message
    Then StudyFlow creates the conversation
    And displays the message to both tutor and student

  Scenario: Continue an existing conversation
    Given a tutor and Valeria have an existing conversation containing her question
    When the tutor selects Valeria and sends a reply
    Then StudyFlow opens and retains the existing history
    And displays the reply after earlier messages to both participants

  Scenario: Enable sending only for text
    Given a tutor has opened a conversation with an assigned student
    When the tutor leaves the message field empty
    Then StudyFlow keeps Send disabled until the message contains text
