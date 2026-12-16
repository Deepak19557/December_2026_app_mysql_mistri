class CreateMistriappSchema < ActiveRecord::Migration[8.0]
  def change
    create_table :categories do |t|
      t.string :name, null: false
      t.string :name_hi
      t.string :slug, null: false
      t.string :tagline, null: false
      t.string :tagline_hi
      t.text :description
      t.text :description_hi
      t.text :skills_list
      t.string :accent_color, null: false, default: "#6d28d9"
      t.string :illustration_key, null: false, default: "plumber"
      t.integer :starting_price
      t.integer :position, null: false, default: 0
      t.timestamps
    end
    add_index :categories, :slug, unique: true
    add_index :categories, :position

    create_table :users do |t|
      t.string :name, null: false
      t.string :email_address, null: false
      t.string :password_digest, null: false
      t.string :phone
      t.string :address
      t.string :city
      t.string :role, null: false, default: "customer"
      t.references :category, foreign_key: true, null: true
      t.integer :experience_years, null: false, default: 0
      t.integer :daily_rate
      t.string :rate_unit, null: false, default: "visit"
      t.boolean :verified, null: false, default: false
      t.boolean :available, null: false, default: true
      t.text :bio
      t.text :skills
      t.string :avatar_key
      t.string :referral_code
      t.integer :referral_points, null: false, default: 0
      t.string :locale, null: false, default: "en"
      t.boolean :terms_accepted, null: false, default: false
      t.timestamps
    end
    add_index :users, :email_address, unique: true
    add_index :users, :role
    add_index :users, :verified
    add_index :users, :referral_code, unique: true

    create_table :sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :ip_address
      t.string :user_agent
      t.timestamps
    end

    create_table :bookings do |t|
      t.string :booking_code, null: false
      t.references :customer, null: false, foreign_key: { to_table: :users }
      t.references :category, null: false, foreign_key: true
      t.references :mistri, null: true, foreign_key: { to_table: :users }
      t.string :title, null: false
      t.text :description, null: false
      t.string :address, null: false
      t.string :city
      t.string :phone
      t.date :preferred_date, null: false
      t.string :preferred_slot, null: false, default: "Morning (9 AM - 12 PM)"
      t.integer :budget
      t.integer :agreed_price
      t.string :status, null: false, default: "open"
      t.datetime :completed_at
      t.timestamps
    end
    add_index :bookings, :booking_code, unique: true
    add_index :bookings, :status
    add_index :bookings, :preferred_date

    create_table :quotes do |t|
      t.references :booking, null: false, foreign_key: true
      t.references :mistri, null: false, foreign_key: { to_table: :users }
      t.integer :amount, null: false
      t.string :rate_type, null: false, default: "fixed"
      t.integer :estimated_days, null: false, default: 1
      t.text :message
      t.string :status, null: false, default: "pending"
      t.timestamps
    end
    add_index :quotes, %i[booking_id mistri_id], unique: true
    add_index :quotes, :status

    create_table :reviews do |t|
      t.references :booking, null: false, foreign_key: true, index: { unique: true }
      t.references :customer, null: false, foreign_key: { to_table: :users }
      t.references :mistri, null: false, foreign_key: { to_table: :users }
      t.integer :rating, null: false
      t.text :comment
      t.timestamps
    end

    create_table :messages do |t|
      t.references :booking, null: false, foreign_key: true
      t.references :sender, null: false, foreign_key: { to_table: :users }
      t.text :body, null: false
      t.datetime :read_at
      t.timestamps
    end

    create_table :wallet_transactions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :booking, null: true, foreign_key: true
      t.integer :amount, null: false
      t.string :kind, null: false
      t.string :description
      t.timestamps
    end

    create_table :contacts do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.string :subject, null: false
      t.text :message, null: false
      t.string :status, null: false, default: "new"
      t.timestamps
    end

    create_table :help_articles do |t|
      t.string :category_slug, null: false
      t.string :category_name, null: false
      t.string :category_name_hi
      t.string :category_description
      t.string :slug, null: false
      t.string :title, null: false
      t.string :title_hi
      t.text :body, null: false
      t.text :body_hi
      t.boolean :popular, null: false, default: false
      t.integer :position, null: false, default: 0
      t.timestamps
    end
    add_index :help_articles, :slug, unique: true
    add_index :help_articles, :category_slug
  end
end
