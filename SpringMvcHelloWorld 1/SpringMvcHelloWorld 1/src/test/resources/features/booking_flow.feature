@booking
Feature: Interior Design Booking Flow

  As a client
  I want to submit my interior design project details
  So that I can get a consultation booking

  Scenario: Successful booking submission
    Given the booking page is accessible
    When I submit a booking with the following details:
      | name    | email             | phone      | details                   |
      | John Doe| john@example.com | 9876543210 | Luxury living room design |
    Then I should be redirected to the success page
    And the success page should show my booking summary
