class UpdateUsersJob < ApplicationJob
  queue_as :default

  def perform
    timestamp = Time.now.strftime('%B %e, %Y %l:%M %P')
    UserDetail.update_all(profile: "profile from job #{timestamp}")
  end
end
