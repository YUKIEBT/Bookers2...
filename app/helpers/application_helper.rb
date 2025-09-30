module ApplicationHelper
  def get_profile_image(user, width, height)
    if user.profile_image.attached?
      user.profile_image.variant(resize_to_limit: [width, height]).processed
    else
      asset_path('no_image.jpg')
    end
  end
end
