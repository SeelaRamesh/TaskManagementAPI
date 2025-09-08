class ApplicationController < ActionController::API

    def current_user
        # We are only mentioning that user1 always exist!.
        @current_user ||= User.find_by(id:1)
    end
end
