# == Schema Information
#
# Table name: url_processings
#
#  id           :bigint           not null, primary key
#  input_url    :string
#  status       :integer
#  og_image_url :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
class UrlProcessing < ApplicationRecord
  enum :status, pending: 0, in_progress: 1, success: 2, failure: 3

  validates :input_url, presence: true

  STATUS_MESSAGES = {
    pending: 'Trying to retrieve image data...',
    in_progress: 'Started background process...',
    failure: 'Failed to retrieve image data.'
  }.freeze

  def status_message
    STATUS_MESSAGES[status.to_sym]
  end
end
