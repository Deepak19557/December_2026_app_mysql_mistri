puts "Seeding MistriApp database..."

categories_data = [
  {
    name: "Painter",
    name_hi: "पेंटर",
    slug: "painter",
    tagline: "We provide professional painting services for residential, commercial, and industrial properties.",
    tagline_hi: "हम आवासीय और व्यावसायिक संपत्तियों के लिए पेशेवर पेंटिंग सेवाएँ प्रदान करते हैं।",
    description: "From interior emulsions and waterproof exterior coatings to designer wall textures, putty work, and color consultation, our painters deliver clean, long-lasting finishes.",
    skills_list: "Interior & Exterior, Texture & Wall Paint, Color Consultation, Putty & Primer",
    accent_color: "#7c3aed",
    illustration_key: "painter",
    position: 1
  },
  {
    name: "Carpenter",
    name_hi: "बढ़ई (कारपेंटर)",
    slug: "carpenter",
    tagline: "We provide professional carpentry services for residential and commercial spaces.",
    tagline_hi: "हम घरों और दुकानों के लिए कुशल बढ़ई और फर्नीचर सेवाएँ प्रदान करते हैं।",
    description: "Custom furniture making, modular kitchen fittings, door and window repairs, lock installation, wardrobe hinges, and complete wooden interior work.",
    skills_list: "Custom Furniture, Wooden Interiors, Repairs & Maintenance, Door & Lock Fitting",
    accent_color: "#f97316",
    illustration_key: "carpenter",
    position: 2
  },
  {
    name: "Electrician",
    name_hi: "इलेक्ट्रीशियन",
    slug: "electrician",
    tagline: "We provide reliable and professional electrical services for residential, commercial, and industrial properties.",
    tagline_hi: "हम घरों और कार्यालयों के लिए सुरक्षित और भरोसेमंद बिजली सेवाएँ प्रदान करते हैं।",
    description: "Safe house wiring, MCB and switchboard installation, fan and inverter setup, fault troubleshooting, and appliance electrical connections.",
    skills_list: "Wiring & Installation, Repairs & Troubleshooting, Switchboard Setup, Inverter & MCB",
    accent_color: "#3b82f6",
    illustration_key: "electrician",
    position: 3
  },
  {
    name: "Plumber",
    name_hi: "प्लंबर",
    slug: "plumber",
    tagline: "We provide reliable plumbing services for homes, shops and offices.",
    tagline_hi: "हम घरों, दुकानों और कार्यालयों के लिए भरोसेमंद प्लंबिंग सेवाएँ प्रदान करते हैं।",
    description: "Our services include tap and mixer repair, pipe leakage repair, new pipeline fitting, bathroom and kitchen fittings, wash basin, sink and toilet installation, water tank and motor connections, geyser fitting, and drainage clearing.",
    skills_list: "Leak Repairs, Pipe Installation, Bathroom Fitting, Tank & Motor Setup",
    accent_color: "#0f766e",
    illustration_key: "plumber",
    position: 4
  },
  {
    name: "Mason (Mistri)",
    name_hi: "राजमिस्त्री",
    slug: "mason",
    tagline: "We provide skilled masonry services for residential and commercial construction projects.",
    tagline_hi: "हम निर्माण और मरम्मत कार्यों के लिए अनुभवी राजमिस्त्री सेवाएँ प्रदान करते हैं।",
    description: "Brickwork, plastering, tile and marble laying, waterproofing, boundary walls, and home renovation repairs handled by experienced masons.",
    skills_list: "Building Construction, Wall & Floor Work, Repairs & Renovation, Plaster & Tiling",
    accent_color: "#f43f5e",
    illustration_key: "mason",
    position: 5
  }
]

categories = {}
categories_data.each do |attrs|
  cat = Category.find_or_initialize_by(slug: attrs[:slug])
  cat.update!(attrs)
  categories[attrs[:slug]] = cat
end

customer = User.find_or_initialize_by(email_address: "customer@mistriapp.com")
customer.update!(
  name: "Rahul Sharma",
  phone: "+91 98765 43210",
  city: "Indore",
  address: "42 Vijay Nagar, Indore",
  role: "customer",
  password: "password123",
  password_confirmation: "password123",
  terms_accepted: true
)

customer2 = User.find_or_initialize_by(email_address: "anita@mistriapp.com")
customer2.update!(
  name: "Anita Verma",
  phone: "+91 98260 11223",
  city: "Rewa",
  address: "Civil Lines, Rewa",
  role: "customer",
  password: "password123",
  password_confirmation: "password123",
  terms_accepted: true
)

mistris_data = [
  {
    name: "Suresh Tiwari",
    email_address: "suresh@mistriapp.com",
    phone: "+91 98931 10001",
    city: "Rewa",
    address: "Sirmour Chowk, Rewa",
    category: categories["plumber"],
    experience_years: 12,
    daily_rate: 350,
    rate_unit: "visit",
    verified: true,
    available: true,
    avatar_key: "worker_cap",
    bio: "12+ years resolving pipe leaks, bathroom fittings, motor & overhead tank plumbing across Rewa and nearby towns.",
    skills: "Leak Repairs, Pipe Installation, Bathroom Fitting, Tank & Motor"
  },
  {
    name: "Dinesh Mishra",
    email_address: "dinesh@mistriapp.com",
    phone: "+91 98931 10002",
    city: "Indore",
    address: "Palasia Square, Indore",
    category: categories["electrician"],
    experience_years: 8,
    daily_rate: 400,
    rate_unit: "visit",
    verified: true,
    available: true,
    avatar_key: "worker_white_helmet",
    bio: "Licensed residential and commercial electrician specializing in wiring, MCB panels, inverter backups, and fault repair.",
    skills: "Wiring & Installation, Repairs & Troubleshooting, Switchboard Setup"
  },
  {
    name: "Mahesh Vishwakarma",
    email_address: "mahesh@mistriapp.com",
    phone: "+91 98931 10003",
    city: "Rewa",
    address: "Narendra Nagar, Rewa",
    category: categories["carpenter"],
    experience_years: 22,
    daily_rate: 1000,
    rate_unit: "day",
    verified: true,
    available: true,
    avatar_key: "man_mustache",
    bio: "Master carpenter with 22+ years of experience crafting wardrobes, modular kitchens, wooden doors, and custom furniture.",
    skills: "Custom Furniture, Wooden Interiors, Repairs & Maintenance"
  },
  {
    name: "Rakesh Singh",
    email_address: "rakesh@mistriapp.com",
    phone: "+91 98931 10004",
    city: "Indore",
    address: "Bhawarkua, Indore",
    category: categories["painter"],
    experience_years: 6,
    daily_rate: 15,
    rate_unit: "sqft",
    verified: true,
    available: true,
    avatar_key: "young_man",
    bio: "Clean interior & exterior painting, wall putty, damp proofing, and designer texture work.",
    skills: "Interior & Exterior, Texture & Wall Paint, Color Consultation"
  },
  {
    name: "Mayur Rajput",
    email_address: "mayur@mistriapp.com",
    phone: "+91 98931 10005",
    city: "Bhopal",
    address: "MP Nagar, Bhopal",
    category: categories["plumber"],
    experience_years: 5,
    daily_rate: 300,
    rate_unit: "visit",
    verified: false,
    available: true,
    avatar_key: nil,
    bio: "Fast doorstep plumbing for kitchen sinks, geysers, and bathroom leak repairs.",
    skills: "Leak Repairs, Pipe Installation, Bathroom Fitting"
  },
  {
    name: "Ramesh Patel",
    email_address: "ramesh@mistriapp.com",
    phone: "+91 98931 10006",
    city: "Rewa",
    address: "University Road, Rewa",
    category: categories["mason"],
    experience_years: 15,
    daily_rate: 900,
    rate_unit: "day",
    verified: true,
    available: true,
    avatar_key: "man_mustache",
    bio: "Experienced rajmistri for plastering, tile fitting, brick masonry, and roof waterproofing.",
    skills: "Building Construction, Wall & Floor Work, Repairs & Renovation"
  }
]

mistris = {}
mistris_data.each do |attrs|
  u = User.find_or_initialize_by(email_address: attrs[:email_address])
  u.update!(attrs.merge(role: "mistri", password: "password123", password_confirmation: "password123", terms_accepted: true))
  mistris[attrs[:email_address]] = u
end

# Sample Bookings, Quotes, Reviews, Wallet Transactions
suresh = mistris["suresh@mistriapp.com"]
dinesh = mistris["dinesh@mistriapp.com"]

if Booking.count.zero?
  b1 = Booking.create!(
    customer: customer,
    category: categories["plumber"],
    title: "Kitchen sink pipe leak and tap replacement",
    description: "Water is dripping under the kitchen sink and the main mixer tap needs replacement.",
    address: "42 Vijay Nagar, Indore",
    city: "Indore",
    phone: customer.phone,
    preferred_date: Date.tomorrow,
    preferred_slot: Booking::TIME_SLOTS[0],
    budget: 600,
    status: "open"
  )
  Quote.create!(
    booking: b1,
    mistri: suresh,
    amount: 450,
    rate_type: "fixed",
    estimated_days: 1,
    message: "Includes sealing the sink drain joint and installing your new mixer tap."
  )
  Message.create!(booking: b1, sender: suresh, body: "Namaste Rahul ji, I can visit tomorrow morning at 10 AM with spare washers and teflon tape.")

  b2 = Booking.create!(
    customer: customer,
    category: categories["electrician"],
    mistri: dinesh,
    title: "Living room ceiling fan and MCB switchboard check",
    description: "One fan regulator is sparking and we need a new 6A/16A socket installed.",
    address: "42 Vijay Nagar, Indore",
    city: "Indore",
    phone: customer.phone,
    preferred_date: 3.days.ago.to_date,
    preferred_slot: Booking::TIME_SLOTS[1],
    budget: 500,
    agreed_price: 450,
    status: "completed",
    completed_at: 2.days.ago
  )
  Quote.create!(
    booking: b2,
    mistri: dinesh,
    amount: 450,
    rate_type: "fixed",
    estimated_days: 1,
    message: "Complete checkup and new modular socket fitting.",
    status: "accepted"
  )
  Review.create!(
    booking: b2,
    customer: customer,
    mistri: dinesh,
    rating: 5,
    comment: "Very punctual, neat wiring work, and charged exactly the quoted amount."
  )
  WalletTransaction.create!(
    user: dinesh,
    booking: b2,
    amount: 450,
    kind: "earning",
    description: "Completed booking #{b2.booking_code} (#{b2.title})"
  )

  b3 = Booking.create!(
    customer: customer2,
    category: categories["plumber"],
    title: "Overhead water tank float valve installation",
    description: "Terrace water tank overflows when motor is on. Need automatic float valve installed.",
    address: "Civil Lines, Rewa",
    city: "Rewa",
    phone: customer2.phone,
    preferred_date: Date.current + 2.days,
    preferred_slot: Booking::TIME_SLOTS[0],
    budget: 500,
    status: "open"
  )
  Message.create!(booking: b3, sender: customer2, body: "Please bring a good quality brass float valve if possible.")
end

# Help Center Articles
help_articles = [
  {
    category_slug: "getting-started",
    category_name: "Getting Started",
    category_name_hi: "शुरुआत करें",
    category_description: "Learn what MistriApp is and how to create your free customer or mistri account.",
    slug: "what-is-mistriapp",
    title: "What is MistriApp?",
    title_hi: "MistriApp क्या है?",
    body: "MistriApp connects homeowners and businesses with trusted local mistris — plumbers, electricians, carpenters, painters, and masons. Describe your work once, compare transparent quotes from local professionals, chat directly, and pay only after the work is completed.",
    popular: true,
    position: 1
  },
  {
    category_slug: "getting-started",
    category_name: "Getting Started",
    category_name_hi: "शुरुआत करें",
    category_description: "Learn what MistriApp is and how to create your free customer or mistri account.",
    slug: "how-do-i-create-an-account",
    title: "How do I create an account?",
    title_hi: "मैं अपना खाता कैसे बनाऊँ?",
    body: "Click 'Sign In' in the top navigation bar and choose 'Create Account' (or go directly to Sign Up). Choose whether you are joining as a Customer or a Mistri, fill in your name, phone number, email, and address, and you're ready in under a minute.",
    popular: true,
    position: 2
  },
  {
    category_slug: "bookings-and-services",
    category_name: "Bookings & Quotes",
    category_name_hi: "बुकिंग और कोटेशन",
    category_description: "Posting work requests, comparing quotes, cancelling bookings, and marking work complete.",
    slug: "how-do-i-book-a-mistri-for-a-service",
    title: "How do I book a mistri?",
    title_hi: "मैं मिस्त्री कैसे बुक करूँ?",
    body: "Choose any service from the home page or Services page, click 'Book Now', describe the work you need, choose your preferred date and time slot, and submit. Nearby mistris will send their quotes so you can compare ratings and hire the mistri you prefer.",
    popular: true,
    position: 3
  },
  {
    category_slug: "bookings-and-services",
    category_name: "Bookings & Quotes",
    category_name_hi: "बुकिंग और कोटेशन",
    category_description: "Posting work requests, comparing quotes, cancelling bookings, and marking work complete.",
    slug: "how-is-a-booking-marked-complete",
    title: "How is a booking marked as completed?",
    title_hi: "बुकिंग को पूर्ण कैसे चिह्नित किया जाता है?",
    body: "Once the mistri finishes the job to your satisfaction and you have settled payment directly, open your booking under 'My Bookings' and click 'Work Finished'. You will then be able to leave a 1 to 5 star rating and review.",
    popular: true,
    position: 4
  },
  {
    category_slug: "bookings-and-services",
    category_name: "Bookings & Quotes",
    category_name_hi: "बुकिंग और कोटेशन",
    category_description: "Posting work requests, comparing quotes, cancelling bookings, and marking work complete.",
    slug: "why-cant-i-create-a-second-booking",
    title: "How do I cancel or reschedule a booking?",
    title_hi: "मैं बुकिंग रद्द या समय बदलाव कैसे करूँ?",
    body: "Open 'My Bookings', select the booking, and click 'Cancel Booking' any time before work starts. You can also send a chat message to your hired mistri to agree on a new time slot.",
    popular: true,
    position: 5
  },
  {
    category_slug: "payments-and-invoicing",
    category_name: "Payments & Pricing",
    category_name_hi: "भुगतान और मूल्य",
    category_description: "Understand how quotes work, direct payments after completion, and zero advance fees.",
    slug: "what-payment-methods-are-supported",
    title: "How do I pay the mistri?",
    title_hi: "मैं मिस्त्री को भुगतान कैसे करूँ?",
    body: "MistriApp never charges an advance payment through the app. You agree on the price via quotes before hiring and pay the mistri directly in cash or UPI after the work is completed.",
    popular: true,
    position: 6
  },
  {
    category_slug: "safety-and-verification",
    category_name: "Safety & Trust",
    category_name_hi: "सुरक्षा और भरोसा",
    category_description: "Verified badges, genuine customer reviews, and reporting safety concerns.",
    slug: "verified-mistri-badge",
    title: "What does the Verified badge mean?",
    title_hi: "सत्यापित (Verified) बैज का क्या मतलब है?",
    body: "A green Verified badge indicates that our team has verified the mistri's identity details, phone number, and primary trade experience.",
    popular: false,
    position: 7
  },
  {
    category_slug: "for-mistris",
    category_name: "For Mistris",
    category_name_hi: "मिस्त्रियों के लिए",
    category_description: "Joining as a mistri, finding jobs, sending quotes, and tracking wallet earnings.",
    slug: "how-to-send-quotes-as-a-mistri",
    title: "How do mistris get jobs and send quotes?",
    title_hi: "मिस्त्री काम कैसे पाएँ और कोटेशन कैसे भेजें?",
    body: "After signing up with the 'Mistri' role, open your Mistri Portal to view open customer bookings matching your trade. Click 'View & Quote', enter your fair price and estimated days, and message the customer if you have questions.",
    popular: false,
    position: 8
  },
  {
    category_slug: "account-and-profile",
    category_name: "Account & Profile",
    category_name_hi: "खाता और प्रोफ़ाइल",
    category_description: "Managing passwords, profile details, language settings, and support.",
    slug: "switching-between-english-and-hindi",
    title: "How do I switch between English and Hindi?",
    title_hi: "अंग्रेजी और हिंदी के बीच भाषा कैसे बदलें?",
    body: "Use the EN / HI language switcher in the top navigation bar at any time to switch interface labels and help guides between English and Hindi.",
    popular: false,
    position: 9
  }
]

help_articles.each do |attrs|
  art = HelpArticle.find_or_initialize_by(slug: attrs[:slug])
  art.update!(attrs)
end

puts "Seeded #{Category.count} categories, #{User.mistris.count} mistris, #{Booking.count} bookings, #{HelpArticle.count} help articles."
