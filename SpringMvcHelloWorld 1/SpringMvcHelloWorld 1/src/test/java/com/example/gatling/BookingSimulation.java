package com.example.gatling;

import static io.gatling.javaapi.core.CoreDsl.*;
import static io.gatling.javaapi.http.HttpDsl.*;

import io.gatling.javaapi.core.*;
import io.gatling.javaapi.http.*;

public class BookingSimulation extends Simulation {

    HttpProtocolBuilder httpProtocol = http
        .baseUrl("http://localhost:8080/SpringMvcHelloWorld") // Base URL of your app
        .acceptHeader("text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8")
        .acceptLanguageHeader("en-US,en;q=0.5")
        .acceptEncodingHeader("gzip, deflate")
        .userAgentHeader("Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:89.0) Gecko/20100101 Firefox/89.0");

    ScenarioBuilder scn = scenario("Booking Load Test")
        .exec(http("Go to Booking Page")
            .get("/booking"))
        .pause(1)
        .exec(http("Submit Booking")
            .post("/booking")
            .formParam("name", "Gatling Tester")
            .formParam("email", "gatling@test.com")
            .formParam("phone", "1234567890")
            .formParam("details", "Performance test booking submission")
            .check(status().is(302))); // Check for redirect

    {
        setUp(
            scn.injectOpen(
                atOnceUsers(10),           // 1. 10 users at once
                rampUsers(50).during(20)   // 2. Ramp up to 50 users over 20 seconds
            )
        ).protocols(httpProtocol);
    }
}
