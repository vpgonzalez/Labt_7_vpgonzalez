require "test_helper"

class TreatmentsControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get new_appointment_treatment_url(appointments(:one))
    assert_response :success
  end

  test "should create treatment with valid params" do
    assert_difference("Treatment.count", 1) do
      post appointment_treatments_url(appointments(:one)), params: {
        treatment: {
          name: "Vitamin",
          medication: "Vitamin C",
          dosage: "100mg",
          administered_at: Time.current,
          notes: "Daily"
        }
      }
    end

    assert_redirected_to appointment_url(appointments(:one))
    assert_equal "Treatment created successfully.", flash[:notice]
  end

  test "should not create treatment with invalid params" do
    assert_no_difference("Treatment.count") do
      post appointment_treatments_url(appointments(:one)), params: {
        treatment: {
          name: "",
          medication: "",
          dosage: "",
          administered_at: nil
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should get edit" do
    treatment = treatments(:one)

    get edit_appointment_treatment_url(treatment.appointment, treatment)

    assert_response :success
  end
  

  test "should update treatment with valid params" do
    treatment = treatments(:one)

    patch appointment_treatment_url(appointments(:one), treatment), params: {
      treatment: {
        name: "Updated Treatment"
      }
    }

    assert_redirected_to appointment_url(appointments(:one))
    assert_equal "Treatment updated successfully.", flash[:notice]
  end

  test "should destroy treatment" do
    treatment = treatments(:two)

    assert_difference("Treatment.count", -1) do
      delete appointment_treatment_url(appointments(:two), treatment)
    end

    assert_redirected_to appointment_url(appointments(:two))
    assert_equal "Treatment deleted successfully.", flash[:notice]
  end
end