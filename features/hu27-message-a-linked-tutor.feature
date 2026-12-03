@HU27
Feature: Message a linked tutor

  Scenario: Send a message to a tutor
    Given a student has a linked tutor and opens the identified tutor conversation in Messages
    When the student enters a question and selects Send
    Then StudyFlow displays the message in the conversation with its sender and time

  Scenario Outline: Prevent blank messages
    Given a student is viewing a linked tutor conversation
    When the student enters "<content>"
    Then StudyFlow keeps Send disabled

    Examples:
      | content     |
      | no text     |
      | only spaces |

  Scenario: Read a reply and message history
    Given a tutor has replied to a student message
    When the student reopens the conversation in Messages
    Then StudyFlow displays sent and received messages in chronological order with their senders and times
    And retains the earlier history

  Scenario: Handle an unlinked student
    Given a student has no linked tutor
    When the student opens Messages
    Then StudyFlow displays "Aún no tienes un tutor vinculado"
    And offers "Ir a configuración" to begin linking
