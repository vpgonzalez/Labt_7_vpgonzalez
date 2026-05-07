require "test_helper"

class VetsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get vets_url
    assert_response :success
  end

  test "should get show" do
    get vet_url(vets(:one))
    assert_response :success
  end

  test "should create vet with valid params" do
    assert_difference("Vet.count", 1) do
      post vets_url, params: {
        vet: {
          first_name: "Pedro",
          last_name: "Perez",
          email: "pedro@test.com",
          phone: "912345678",
          specialization: "Surgery"
        }
      }
    end

    assert_redirected_to vet_url(Vet.last)
    assert_equal "Vet created successfully.", flash[:notice]
  end

  test "should not create vet with invalid params" do
    assert_no_difference("Vet.count") do
      post vets_url, params: {
        vet: {
          first_name: "",
          last_name: "",
          email: "bad-email",
          phone: ""
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should update vet with valid params" do
    vet = vets(:one)

    patch vet_url(vet), params: {
      vet: {
        first_name: "Updated"
      }
    }

    assert_redirected_to vet_url(vet)
    assert_equal "Vet updated successfully.", flash[:notice]
  end

  test "should destroy vet" do
    vet = vets(:two)

    assert_difference("Vet.count", -1) do
      delete vet_url(vet)
    end

    assert_redirected_to vets_url
    assert_equal "Vet deleted successfully.", flash[:notice]
  end
end