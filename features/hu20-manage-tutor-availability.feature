@HU20
Feature: Manage tutor availability

  Scenario: Publish an available time block
    Given a tutor has a free Friday from 15:00 to 16:00
    When the tutor publishes a block for that date and time
    Then StudyFlow displays the block as available to linked students

  Scenario Outline: Reject invalid time blocks
    Given a tutor is managing availability
    When the tutor attempts to publish "<block>"
    Then StudyFlow rejects the invalid block

    Examples:
      | block                                       |
      | a block ending before or at its start       |
      | a block overlapping another published block |

  Scenario: Edit a free block
    Given a tutor has a published block without a pending request or confirmed session
    When the tutor edits it to another valid future time
    Then StudyFlow updates the availability shown to linked students

  Scenario: Withdraw a free block
    Given a tutor has a published block without pending requests or confirmed sessions
    When the tutor withdraws the block
    Then StudyFlow removes it from student availability

  Scenario Outline: Protect occupied blocks
    Given a tutor has a block with a "<booking>"
    When the tutor attempts to edit or withdraw that block as free
    Then StudyFlow prevents that change

    Examples:
      | booking           |
      | pending request   |
      | confirmed session |

  Scenario: Show only eligible blocks
    Given a tutor has free future, occupied and past blocks
    When a linked student opens the tutor's availability
    Then StudyFlow offers only published free blocks whose start time has not passed
