package com.example.cucumber;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.web.WebAppConfiguration;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;
import org.springframework.mock.web.MockHttpSession;

import java.util.List;
import java.util.Map;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

public class BookingStepDefinitions {

    @Autowired
    private WebApplicationContext wac;

    private MockMvc mockMvc;
    private MockHttpSession session;

    @Given("the booking page is accessible")
    public void the_booking_page_is_accessible() throws Exception {
        mockMvc = MockMvcBuilders.webAppContextSetup(wac).build();
        session = new MockHttpSession();
        
        // Mock a logged in user in session
        com.example.dto.UserDTO user = new com.example.dto.UserDTO();
        user.setId(1);
        user.setEmail("test@example.com");
        session.setAttribute("user", user);
        
        // Generate and set a valid token
        String token = com.example.security.JwtUtil.generateToken("test@example.com");
        session.setAttribute("token", token);

        mockMvc.perform(get("/booking").session(session))
                .andExpect(status().isOk())
                .andExpect(view().name("booking"));
    }

    @When("I submit a booking with the following details:")
    public void i_submit_a_booking_with_the_following_details(DataTable dataTable) throws Exception {
        List<Map<String, String>> data = dataTable.asMaps(String.class, String.class);
        Map<String, String> row = data.get(0);

        mockMvc.perform(post("/booking")
                        .session(session)
                        .param("name", row.get("name"))
                        .param("email", row.get("email"))
                        .param("phone", row.get("phone"))
                        .param("details", row.get("details")))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("/success"));
    }

    @Then("I should be redirected to the success page")
    public void i_should_be_redirected_to_the_success_page() throws Exception {
        mockMvc.perform(get("/success").session(session))
                .andExpect(status().isOk())
                .andExpect(view().name("success"));
    }

    @And("the success page should show my booking summary")
    public void the_success_page_should_show_my_booking_summary() throws Exception {
        mockMvc.perform(get("/success").session(session))
                .andExpect(request().sessionAttribute("latestBooking", org.hamcrest.Matchers.notNullValue()));
    }
}
