module UsersHelper
  def render_follow_button(current_user, target_user)
    # Return: Rendered follow button depending on the case

    case true
    when current_user.following?(target_user)
      follow = Follow.find_by(follower: current_user, followed: target_user)
      render partial: "follows/unfollow", locals: { follow: follow }
    when current_user.requested?(target_user)
      request = Requested.find_by(requester: current_user, requestee: target_user)
      render partial: "follow_requests/cancel", locals: { follow_request: request }
    else
      render partial: "follow_requests/form", locals: { user_target: @target_user }
    end
  end
end
