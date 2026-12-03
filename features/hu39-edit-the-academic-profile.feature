@HU39
Feature: Edit the academic profile

  Scenario: Update academic profile information
    Given a student opens account settings and can view the current name, degree program, term and profile photo
    When the student changes these details and saves
    Then StudyFlow displays the updated profile information throughout the platform
    And preserves prior academic history

  Scenario: Change email after verification
    Given a student requests to change the account email
    When the student correctly confirms the current password and saves the new valid email
    Then StudyFlow updates the account email throughout the platform

  Scenario: Reject an unverified email change
    Given a student attempts to change the account email
    When the student enters an incorrect current password
    Then StudyFlow rejects the change and retains the previous email

  Scenario: Reject incomplete profile edits
    Given a student edits an academic profile
    When the student leaves a required field empty and attempts to save
    Then StudyFlow does not save the incomplete edit
