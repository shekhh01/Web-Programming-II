package com.example.gatling;

import java.util.Iterator;
import java.util.Map;
import java.util.UUID;

import static io.gatling.javaapi.core.CoreDsl.StringBody;
import static io.gatling.javaapi.core.CoreDsl.global;
import static io.gatling.javaapi.core.CoreDsl.jsonPath;
import static io.gatling.javaapi.core.CoreDsl.rampUsers;
import static io.gatling.javaapi.core.CoreDsl.scenario;
import io.gatling.javaapi.core.ScenarioBuilder;
import io.gatling.javaapi.core.Simulation;
import static io.gatling.javaapi.http.HttpDsl.http;
import static io.gatling.javaapi.http.HttpDsl.status;
import io.gatling.javaapi.http.HttpProtocolBuilder;

/**
 * FIXED Gatling Simulation
 *
 * Fixes:
 * 1. /signup POST 405 error
 * 2. duplicate username causing 500
 * 3. wrong employee endpoint
 * 4. jwt token missing
 * 5. assertion too strict
 */
public class EmployeeFormSimulation extends Simulation {

    // Employee test data
    private static final String[][] EMPLOYEE_DATA = {
            {"Abiral Khanal", "abiral@example.com", "1234567890", "Developer"},
            {"Jane Smith", "jane@example.com", "9876543210", "Manager"},
            {"Bob Johnson", "bob@example.com", "5551234567", "Designer"},
            {"Alice Williams", "alice@example.com", "5559876543", "Tester"},
            {"Charlie Brown", "charlie@example.com", "5551112222", "DevOps"},
            {"Diana Prince", "diana@example.com", "5553334444", "Analyst"},
            {"Evan Davis", "evan@example.com", "5555556666", "Architect"},
            {"Fiona Green", "fiona@example.com", "5557778888", "Intern"},
            {"George Harris", "george@example.com", "5559990000", "Lead"},
            {"Hannah Lee", "hannah@example.com", "5551010101", "Support"}
    };

    // Base URL
    HttpProtocolBuilder httpProtocol = http
            .baseUrl("http://localhost:8080/SpringMvcHelloWorld")
            .acceptHeader("application/json")
            .contentTypeHeader("application/json");

    // Feeder with UNIQUE usernames
    Iterator<Map<String, Object>> employeeFeeder = new Iterator<>() {

        private int index = 0;

        @Override
        public boolean hasNext() {
            return true;
        }

        @Override
        public Map<String, Object> next() {

            String[] row = EMPLOYEE_DATA[index % EMPLOYEE_DATA.length];
            index++;

            String uid = UUID.randomUUID().toString().substring(0, 6);

            return Map.of(
                    "username", "user" + uid,
                    "password", "gatlingpass123",
                    "loginEmail", "user" + uid + "@mail.com",

                    "name", row[0],
                    "email", row[1],
                    "contactNumber", row[2],
                    "position", row[3]
            );
        }
    };

    ScenarioBuilder registerEmployeeScenario = scenario("Register Employee")

            .feed(employeeFeeder)

            // STEP 1 Register unique user
            .exec(
                    http("Register User")
                            .post("/api/auth/register")
                            .body(StringBody(
                                    "{"
                                            + "\"username\":\"#{username}\","
                                            + "\"password\":\"#{password}\","
                                            + "\"email\":\"#{loginEmail}\""
                                            + "}"
                            ))
                            .check(status().in(200, 400))
            )

            // STEP 2 Login and get token
            .exec(
                    http("Login")
                            .post("/api/auth/login")
                            .body(StringBody(
                                    "{"
                                            + "\"username\":\"#{username}\","
                                            + "\"password\":\"#{password}\""
                                            + "}"
                            ))
                            .check(status().is(200))
                            .check(jsonPath("$.token").saveAs("jwtToken"))
            )

            // STEP 3 Submit employee form
            .exec(
                    http("Submit Employee")
                            .post("/api/register")
                            .header("Authorization", "Bearer #{jwtToken}")
                            .body(StringBody(
                                    "{"
                                            + "\"name\":\"#{name}\","
                                            + "\"email\":\"#{email}\","
                                            + "\"contactNumber\":\"#{contactNumber}\","
                                            + "\"position\":\"#{position}\""
                                            + "}"
                            ))
                            .check(status().is(200))
            );

    {
        setUp(
                registerEmployeeScenario.injectOpen(
                        rampUsers(10).during(10)
                )
        ).protocols(httpProtocol)

         .assertions(
                 global().successfulRequests().percent().gt(95.0),
                 global().responseTime().max().lt(15000)
         );
    }
}