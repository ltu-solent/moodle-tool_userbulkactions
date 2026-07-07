@tool @tool_userbulkactions
Feature: Update user suspended status
  In order to manage a Moodle site
  As an admin
  I need to be able to suspend and unsuspend users

  Background:
    Given the following "users" exist:
      | username | firstname | lastname | email             | suspended |
      | user1    | User      | One      | one@example.com   | 0         |
      | user2    | User      | Two      | two@example.com   | 0         |
      | user3    | User      | Three    | three@example.com | 0         |
      | user4    | User      | Four     | four@example.com  | 0         |
      | user5    | User      | Five     | five@example.com  | 1         |
      | user6    | User      | Six      | siz@example.com   | 1         |
      | user7    | User      | Seven    | seven@example.com | 1         |
      | user8    | User      | Eight    | eight@example.com | 1         |

  @javascript
  Scenario: Suspending one user at a time on Bulk actions page
    When I log in as "admin"
    And I navigate to "Users > Account > Bulk user actions" in site administration
    And I press "Show more..."
    And I set the field "Suspended account" to "No"
    And I press "Add filter"
    And the "Available" select box should contain "User Four"
    And I set the field "Available" to "User Four"
    And I press "Add to selection"
    And I set the field "id_action" to "Suspend"
    And I press "Go"
    And I should see "Are you absolutely sure you want to suspend User Four"
    And I press "Yes"
    And I should see "Changes saved"
    And I press "Continue"
    Then the "Available" select box should not contain "User Four"
    And the "Available" select box should contain "User One"

  @javascript
  Scenario: Unsuspending one user at a time on Bulk actions page
    When I log in as "admin"
    And I navigate to "Users > Account > Bulk user actions" in site administration
    And I press "Show more..."
    And I set the field "Suspended account" to "Yes"
    And I press "Add filter"
    And the "Available" select box should contain "User Eight"
    And I set the field "Available" to "User Eight"
    And I press "Add to selection"
    And I set the field "id_action" to "Unsuspend"
    And I press "Go"
    And I should see "Are you absolutely sure you want to unsuspend User Eight"
    And I press "Yes"
    And I should see "Changes saved"
    And I press "Continue"
    Then the "Available" select box should not contain "User Eight"
    And the "Available" select box should contain "User Five"

  @javascript
  Scenario: Suspending more than one user at a time on Bulk actions page
    When I log in as "admin"
    And I navigate to "Users > Account > Bulk user actions" in site administration
    And I press "Show more..."
    And I set the field "Suspended account" to "No"
    And I press "Add filter"
    And the "Available" select box should contain "User Four"
    And the "Available" select box should contain "User Three"
    And I set the field "Available" to "User Four"
    And I press "Add to selection"
    And I set the field "Available" to "User Three"
    And I press "Add to selection"
    And I set the field "id_action" to "Suspend"
    And I press "Go"
    And I should see "Are you absolutely sure you want to suspend User Four, User Three"
    And I press "Yes"
    And I should see "Changes saved"
    And I press "Continue"
    Then the "Available" select box should not contain "User Four"
    And the "Available" select box should not contain "User Three"
    And the "Available" select box should contain "User One"

  @javascript
  Scenario: Unsuspending more than one user at a time on Bulk actions page
    When I log in as "admin"
    And I navigate to "Users > Account > Bulk user actions" in site administration
    And I press "Show more..."
    And I set the field "Suspended account" to "Yes"
    And I press "Add filter"
    And the "Available" select box should contain "User Eight"
    And the "Available" select box should contain "User Seven"
    And I set the field "Available" to "User Eight"
    And I press "Add to selection"
    And I set the field "Available" to "User Seven"
    And I press "Add to selection"
    And I set the field "id_action" to "Unsuspend"
    And I press "Go"
    And I should see "Are you absolutely sure you want to unsuspend User Eight, User Seven"
    And I press "Yes"
    And I should see "Changes saved"
    And I press "Continue"
    Then the "Available" select box should not contain "User Eight"
    And the "Available" select box should not contain "User Seven"
    And the "Available" select box should contain "User Five"

  @javascript
  Scenario: Suspending one user at a time on Browse users page
    When I log in as "admin"
    And I navigate to "Users > Account > Browse list of users" in site administration
    And I press "Filters"
    And I set the field "Suspended" to "No"
    And I press "Apply"
    Then "User Four" "checkbox" should exist
    And "User Five" "checkbox" should not exist
    And I click on "User Four" "checkbox"
    And the "Bulk user actions" select box should contain "Suspend"
    And I set the field "Bulk user actions" to "Suspend"
    And I should see "Are you absolutely sure you want to suspend User Four"
    And I press "Yes"
    And I should see "Changes saved"
    Then "User Four" "checkbox" should not exist

  @javascript
  Scenario: Suspending more than one user at a time on Browse users page
    When I log in as "admin"
    And I navigate to "Users > Account > Browse list of users" in site administration
    And I press "Filters"
    And I set the field "Suspended" to "No"
    And I press "Apply"
    Then "User Four" "checkbox" should exist
    And "User Three" "checkbox" should exist
    And "User Five" "checkbox" should not exist
    And I click on "User Four" "checkbox"
    And I click on "User Three" "checkbox"
    And the "Bulk user actions" select box should contain "Suspend"
    When I set the field "Bulk user actions" to "Suspend"
    Then I should see "Are you absolutely sure you want to suspend User Four, User Three"
    And I press "Yes"
    And I should see "Changes saved"
    And "User Four" "checkbox" should not exist
    And "User Three" "checkbox" should not exist

  @javascript
  Scenario: Unsuspending one user at a time on Browse users page
    When I log in as "admin"
    And I navigate to "Users > Account > Browse list of users" in site administration
    And I press "Filters"
    And I set the field "Suspended" to "Yes"
    And I press "Apply"
    Then "User Eight" "checkbox" should exist
    And "User Four" "checkbox" should not exist
    And I click on "User Eight" "checkbox"
    And the "Bulk user actions" select box should contain "Unsuspend"
    And I set the field "Bulk user actions" to "Unsuspend"
    And I should see "Are you absolutely sure you want to unsuspend User Eight"
    And I press "Yes"
    And I should see "Changes saved"
    Then "User Eight" "checkbox" should not exist

  @javascript
  Scenario: Unsuspending more than one user at a time on Browse users page
    When I log in as "admin"
    And I navigate to "Users > Account > Browse list of users" in site administration
    And I press "Filters"
    And I set the field "Suspended" to "Yes"
    And I press "Apply"
    Then "User Four" "checkbox" should not exist
    And "User Seven" "checkbox" should exist
    And "User Eight" "checkbox" should exist
    And I click on "User Seven" "checkbox"
    And I click on "User Eight" "checkbox"
    And the "Bulk user actions" select box should contain "Unsuspend"
    When I set the field "Bulk user actions" to "Unsuspend"
    Then I should see "Are you absolutely sure you want to unsuspend User Eight, User Seven"
    And I press "Yes"
    And I should see "Changes saved"
    And "User Seven" "checkbox" should not exist
    And "User Eight" "checkbox" should not exist
