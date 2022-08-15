Rails.application.routes.draw do
  root 'url_processings#new'

  resources 'url_processings', only: [:new, :create, :show] do
    get 'preview', on: :member
  end
end
