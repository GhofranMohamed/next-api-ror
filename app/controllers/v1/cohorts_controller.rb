module V1
  class CohortsController < APIController
    # GET /v1/cohorts/:id/users_progress
    def users_progress
      cohort = Cohort.find(params.require(:id))
      users = cohort.users_with_progress_desc

      render json: {
        cohort_name: cohort.name,
        users: users.as_json(only: %i[id name image], methods: :progress)
      }, status: :ok
    end
  end
end
