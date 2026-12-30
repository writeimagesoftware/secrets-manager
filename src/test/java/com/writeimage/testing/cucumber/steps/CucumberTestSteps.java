package com.writeimage.testing.cucumber.steps;

import com.writeimage.testing.cucumber.glue.ScenarioContext;

import io.cucumber.java.Before;

public class CucumberTestSteps {
  private ScenarioContext scenarioContext = new ScenarioContext();

  @Before
  public void init() {}
}
