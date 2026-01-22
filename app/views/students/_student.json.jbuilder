json.extract! student, :id, :first_name, :last_name, :login_id, :cohort_id, :created_at, :updated_at
json.url student_url(student, format: :json)
