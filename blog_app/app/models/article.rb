class Article < ApplicationRecord
  belongs_to :user
  has_one_attached :image

  before_save :check_if_should_archive

  private

  def check_if_should_archive
    if self.reports_count >= 3
      self.archived = true
    end
  end
end