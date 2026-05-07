require "test_helper"

class AppointmentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get appointments_url
    assert_response :success
  end

  test "should get show" do
    get appointment_url(appointments(:one))
    assert_response :success
  end

  test "should create appointment with valid params" do
    assert_difference("Appointment.count", 1) do
      post appointments_url, params: {
        appointment: {
          date: Time.current + 1.day,
          reason: "New checkup",
          status: "scheduled",
          pet_id: pets(:one).id,
          vet_id: vets(:one).id
        }
      }
    end

    assert_redirected_to appointment_url(Appointment.last)
    assert_equal "Appointment created successfully.", flash[:notice]
  end

  test "should not create appointment with invalid params" do
    assert_no_difference("Appointment.count") do
      post appointments_url, params: {
        appointment: {
          date: "",
          reason: "",
          status: "scheduled",
          pet_id: nil,
          vet_id: nil
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should update appointment with valid params" do
    appointment = appointments(:one)

    patch appointment_url(appointment), params: {
      appointment: {
        reason: "Updated reason"
      }
    }

    assert_redirected_to appointment_url(appointment)
    assert_equal "Appointment updated successfully.", flash[:notice]
  end

  test "should destroy appointment" do
    appointment = appointments(:two)

    assert_difference("Appointment.count", -1) do
      delete appointment_url(appointment)
    end

    assert_redirected_to appointments_url
    assert_equal "Appointment deleted successfully.", flash[:notice]
  end
end