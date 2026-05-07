require "test_helper"

class PetsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pets_url
    assert_response :success
  end

  test "should get show" do
    get pet_url(pets(:one))
    assert_response :success
  end

  test "should create pet with valid params" do
    assert_difference("Pet.count", 1) do
      post pets_url, params: {
        pet: {
          name: "Luna",
          species: "cat",
          breed: "Siamese",
          date_of_birth: "2020-01-01",
          weight: 4.5,
          owner_id: owners(:one).id
        }
      }
    end

    assert_redirected_to pet_url(Pet.last)
    assert_equal "Pet created successfully.", flash[:notice]
  end

  test "should not create pet with invalid params" do
    assert_no_difference("Pet.count") do
      post pets_url, params: {
        pet: {
          name: "",
          species: "dragon",
          breed: "",
          date_of_birth: Date.tomorrow,
          weight: -1,
          owner_id: owners(:one).id
        }
      }
    end

    assert_response :unprocessable_entity
  end

  test "should update pet with valid params" do
    pet = pets(:one)

    patch pet_url(pet), params: {
      pet: {
        name: "Updated Pet"
      }
    }

    assert_redirected_to pet_url(pet)
    assert_equal "Pet updated successfully.", flash[:notice]
  end

  test "should destroy pet" do
    pet = pets(:two)

    assert_difference("Pet.count", -1) do
      delete pet_url(pet)
    end

    assert_redirected_to pets_url
    assert_equal "Pet deleted successfully.", flash[:notice]
  end
end