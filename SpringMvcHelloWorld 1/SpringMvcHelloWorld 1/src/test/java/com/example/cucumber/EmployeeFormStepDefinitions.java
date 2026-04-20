package com.example.cucumber;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.HashMap;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.ObjectMapper;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.Before;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

/**
 * Professional Cucumber Step Definitions
 * Fully fixed for JWT Authentication + Employee Registration API
 */
public class EmployeeFormStepDefinitions {

    private static final String BASE_URL =
            "http://localhost:8080/SpringMvcHelloWorld";

    private static final String TEST_USERNAME = "testuser";
    private static final String TEST_PASSWORD = "testpass123";
    private static final String TEST_EMAIL = "testuser@example.com";

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();

    private String jwtToken;
    private HttpResponse<String> lastResponse;
    private Map<String, Object> lastResponseBody;

    // ==================================================
    // RUN BEFORE EACH SCENARIO
    // ==================================================
    @Before
    public void setUp() throws Exception {

        if (jwtToken != null) {
            return;
        }

        // ==============================================
        // STEP 1: Register User
        // ==============================================
        String signupPayload = objectMapper.writeValueAsString(
                Map.of(
                        "username", TEST_USERNAME,
                        "password", TEST_PASSWORD,
                        "email", TEST_EMAIL
                )
        );

        HttpRequest signupRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/auth/register"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(signupPayload))
                .build();

        HttpResponse<String> signupResponse =
                httpClient.send(signupRequest,
                        HttpResponse.BodyHandlers.ofString());

        System.out.println("SIGNUP STATUS: " + signupResponse.statusCode());
        System.out.println("SIGNUP BODY: " + signupResponse.body());

        // ==============================================
        // STEP 2: Login User
        // ==============================================
        String loginPayload = objectMapper.writeValueAsString(
                Map.of(
                        "username", TEST_USERNAME,
                        "password", TEST_PASSWORD
                )
        );

        HttpRequest loginRequest = HttpRequest.newBuilder()
                .uri(URI.create(BASE_URL + "/api/auth/login"))
                .header("Content-Type", "application/json")
                .POST(HttpRequest.BodyPublishers.ofString(loginPayload))
                .build();

        HttpResponse<String> loginResponse =
                httpClient.send(loginRequest,
                        HttpResponse.BodyHandlers.ofString());

        System.out.println("LOGIN STATUS: " + loginResponse.statusCode());
        System.out.println("LOGIN BODY: " + loginResponse.body());

        Map<String, Object> loginBody =
                objectMapper.readValue(
                        loginResponse.body(),
                        objectMapper.getTypeFactory()
                                .constructMapType(
                                        Map.class,
                                        String.class,
                                        Object.class
                                )
                );

        jwtToken = (String) loginBody.get("token");

        assertNotNull(jwtToken,
                "Failed to obtain JWT token. Is server running?");
    }

    // ==================================================
    // GIVEN
    // ==================================================
    @Given("the employee registration API is available")
    public void theEmployeeRegistrationApiIsAvailable() {
        assertNotNull(jwtToken);
    }

    // ==================================================
    // WHEN
    // ==================================================
    @When("I fill in the employee form with the following data:")
    public void iFillInTheEmployeeFormWithTheFollowingData(
            DataTable dataTable
    ) throws IOException, InterruptedException {

        Map<String, String> formData =
                dataTable.asMaps().get(0);

        HashMap<String, String> payload =
                new HashMap<>();

        payload.put("name",
                convertEmpty(formData.get("name")));

        payload.put("email",
                convertEmpty(formData.get("email")));

        payload.put("contactNumber",
                convertEmpty(formData.get("contactNumber")));

        payload.put("position",
                convertEmpty(formData.get("position")));

        String jsonPayload =
                objectMapper.writeValueAsString(payload);

        HttpRequest request =
                HttpRequest.newBuilder()
                        .uri(URI.create(BASE_URL + "/api/employees"))
                        .header("Content-Type", "application/json")
                        .header("Authorization",
                                "Bearer " + jwtToken)
                        .POST(HttpRequest.BodyPublishers
                                .ofString(jsonPayload))
                        .build();

        lastResponse =
                httpClient.send(
                        request,
                        HttpResponse.BodyHandlers.ofString()
                );

        System.out.println("EMPLOYEE STATUS: "
                + lastResponse.statusCode());

        System.out.println("EMPLOYEE BODY: "
                + lastResponse.body());

        lastResponseBody =
                objectMapper.readValue(
                        lastResponse.body(),
                        objectMapper.getTypeFactory()
                                .constructMapType(
                                        Map.class,
                                        String.class,
                                        Object.class
                                )
                );
    }

    // ==================================================
    // THEN SUCCESS
    // ==================================================
    @Then("the employee should be registered successfully")
    public void theEmployeeShouldBeRegisteredSuccessfully() {

        assertEquals(200,
                lastResponse.statusCode());

        assertEquals("success",
                lastResponseBody.get("status"));
    }

    // ==================================================
    // THEN FAIL
    // ==================================================
    @Then("the registration should fail with validation errors")
    public void theRegistrationShouldFailWithValidationErrors() {

        assertEquals(400,
                lastResponse.statusCode());

        assertEquals("error",
                lastResponseBody.get("status"));
    }

    // ==================================================
    // AND SUCCESS NAME CHECK
    // ==================================================
    @And("the response should contain the employee name {string}")
    public void theResponseShouldContainTheEmployeeName(
            String expectedName
    ) {

        Map<String, Object> employee =
                (Map<String, Object>)
                        lastResponseBody.get("employee");

        assertNotNull(employee);

        assertEquals(expectedName,
                employee.get("name"));
    }

    // ==================================================
    // AND VALIDATION FIELD CHECK
    // ==================================================
    @And("the error response should contain a message for field {string}")
    public void theErrorResponseShouldContainAMessageForField(
            String fieldName
    ) {

        Map<String, String> errors =
                (Map<String, String>)
                        lastResponseBody.get("errors");

        assertNotNull(errors);

        assertTrue(errors.containsKey(fieldName));
    }

    // ==================================================
    // HELPER METHOD
    // ==================================================
    private String convertEmpty(String value) {

        if (value == null) {
            return "";
        }

        if (value.equalsIgnoreCase("[empty]")) {
            return "";
        }

        return value.trim();
    }
}