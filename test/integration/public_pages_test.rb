require "test_helper"

class PublicPagesTest < ActionDispatch::IntegrationTest
  setup do
    @plumber = Category.create!(
      name: "Plumber",
      name_hi: "प्लंबर",
      slug: "plumber",
      tagline: "Reliable plumbing services.",
      skills_list: "Leak Repairs, Pipe Installation",
      accent_color: "#0f766e",
      illustration_key: "plumber",
      position: 1
    )
    @mistri = User.create!(
      name: "Suresh Tiwari",
      email_address: "suresh_test@mistriapp.com",
      password: "password123",
      password_confirmation: "password123",
      role: "mistri",
      category: @plumber,
      experience_years: 12,
      daily_rate: 350,
      city: "Rewa",
      verified: true,
      available: true,
      terms_accepted: true
    )
    @article = HelpArticle.create!(
      category_slug: "getting-started",
      category_name: "Getting Started",
      category_description: "Start here",
      slug: "what-is-mistriapp",
      title: "What is MistriApp?",
      body: "Marketplace for local mistris.",
      popular: true,
      position: 1
    )
  end

  test "home page renders categories, mistris, and search" do
    get root_path
    assert_response :success
    assert_includes response.body, "MISTRI"
    assert_includes response.body, "Plumber"
    assert_includes response.body, "Suresh Tiwari"

    get home_search_path, params: { query: "Plumber" }, as: :json
    assert_response :success
    json = JSON.parse(response.body)
    assert_equal 1, json["categories"].size
    assert_equal 1, json["mistris"].size
  end

  test "categories and mistri directory pages render and filter" do
    get categories_path
    assert_response :success
    assert_includes response.body, "Professional Services for Every Need"

    get category_path(@plumber)
    assert_response :success
    assert_includes response.body, "Book a Plumber in three simple steps"

    get mistri_mistris_path(verified: "1", query: "Suresh")
    assert_response :success
    assert_includes response.body, "Suresh Tiwari"

    get mistri_mistri_path(@mistri)
    assert_response :success
    assert_includes response.body, "12+ Years Experience"
  end

  test "help center, static pages, contact form, chatbot, and locale switching work" do
    get help_center_path
    assert_response :success
    assert_includes response.body, "What is MistriApp?"

    get help_center_search_path(query: "MistriApp")
    assert_response :success
    assert_includes response.body, "What is MistriApp?"

    get help_center_category_path("getting-started")
    assert_response :success

    get help_center_article_path("getting-started", "what-is-mistriapp")
    assert_response :success

    get about_path
    assert_response :success
    assert_includes response.body, "Bringing transparency to home services."

    get how_it_works_path
    assert_response :success
    assert_includes response.body, "6 easy steps"

    get page_path("terms-of-service")
    assert_response :success
    get page_path("privacy-policy")
    assert_response :success

    assert_difference -> { Contact.count }, 1 do
      post contacts_path, params: {
        contact: {
          name: "Priya",
          email: "priya@example.com",
          subject: "A booking or quote",
          message: "Need help with my booking."
        }
      }
    end
    assert_redirected_to new_contact_path

    post chatbot_messages_path, params: { message: "How do I pay?", lang: "en" }, as: :json
    assert_response :success
    assert_includes JSON.parse(response.body)["reply"], "advance payment"

    get root_path(locale: "hi")
    assert_response :success
    assert_includes response.body, "प्लंबर"
  end
end
