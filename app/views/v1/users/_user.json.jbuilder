json.extract!(user, :id, :name, :email, :image, :cohort_id, :created_at, :updated_at)
json.url v1_user_url(user, format: :json)
