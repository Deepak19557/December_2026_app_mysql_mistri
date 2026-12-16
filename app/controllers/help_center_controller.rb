class HelpCenterController < ApplicationController
  def index
    @categories = HelpArticle.ordered.group_by(&:category_slug)
    @popular_articles = HelpArticle.popular.limit(6)
  end

  def search
    @query = params[:query].to_s.strip
    @articles = if @query.present?
                  like = "%#{ActiveRecord::Base.sanitize_sql_like(@query)}%"
                  HelpArticle.where(
                    "title LIKE ? OR body LIKE ? OR title_hi LIKE ? OR body_hi LIKE ?",
                    like, like, like, like
                  ).ordered
                else
                  HelpArticle.ordered
                end
  end

  def category
    @articles = HelpArticle.where(category_slug: params[:category_slug]).ordered
    if @articles.empty?
      redirect_to help_center_path, alert: "Help topic not found."
      return
    end
    @category_name = @articles.first.display_category_name
    @category_description = @articles.first.category_description
  end

  def article
    @article = HelpArticle.find_by!(category_slug: params[:category_slug], slug: params[:slug])
    @related = HelpArticle.where(category_slug: @article.category_slug).where.not(id: @article.id).ordered.limit(4)
  end
end
