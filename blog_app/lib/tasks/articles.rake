namespace :articles do
  desc "Delete articles <6 reports"
  task cleanup: :environment do
    deleted_count = Article.where('reports_count < ?', 6).destroy_all.count
    puts "Successfully deleted #{deleted_count} lightly reported articles."
  end
end