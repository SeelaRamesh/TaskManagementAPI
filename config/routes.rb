Rails.application.routes.draw do

  resources :users ,only:[:show]

  resources :projects do 
    resources :tasks,only:[:index,:create]
  end

  # individual end points 

  resources :tasks , only:[:show,:update,:destroy]

  
end
