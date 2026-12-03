@HU36
Feature: Recommend resources to students

  Scenario: Recommend a resource with an explanation
    Given a tutor has a weekly planning guide and Valeria is linked to the tutor
    When the tutor selects Recommend resource and chooses Valeria
    And enters an explanatory message and sends the recommendation
    Then StudyFlow confirms sending
    And Valeria can view the title, description, tutor name and message and open the guide

  Scenario: Recommend a resource without a message
    Given a tutor has selected a resource and a linked student
    When the tutor sends the recommendation with the message field empty
    Then StudyFlow confirms sending
    And the student can open the recommended resource
