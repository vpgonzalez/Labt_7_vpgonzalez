require "test_helper"

class OwnersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get owners_url
    assert_response :success
  end

  test "should get show" do
    get owner_url(owners(:one))
    assert_response :success
  end

  test "should create owner with valid params" do
    assert_difference("Owner.count", 1) do
      post owners_url, params: {
        owner: {
          first_name: "Pedro",
          last_name: "Alvarez",
          email: "pedro.alvarez@example.com",
          phone: "933333333",
          address: "789 Pine Road"
        }
      }
    end

    assert_redirected_to owner_url(Owner.last)
    assert_equal "Owner created successfully.", flash[:notice]
  end

  test "should not create owner with invalid params" do
    assert_no_difference("Owner.count") do
      post owners_url, params: {
        owner: {
          first_name: "",
          last_name: "",
          email: "bad-email",
          phone: ""
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should update owner with valid params" do
    owner = owners(:one)

    patch owner_url(owner), params: {
      owner: {
        first_name: "UpdatedName"
      }
    }

    assert_redirected_to owner_url(owner)
    assert_equal "Owner updated successfully.", flash[:notice]
  end

  test "should destroy owner" do
    owner = owners(:two)

    assert_difference("Owner.count", -1) do
      delete owner_url(owner)
    end

    assert_redirected_to owners_url
    assert_equal "Owner deleted successfully.", flash[:notice]
  end
end