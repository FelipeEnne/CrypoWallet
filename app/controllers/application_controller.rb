class ApplicationController < ActionController::Base
  ALLOWED_LOCALES = %w[pt-BR en].freeze

  before_action :set_locale

  private

  def set_locale
    if params[:locale].present? && ALLOWED_LOCALES.include?(params[:locale])
      cookies[:locale] = { value: params[:locale], httponly: true, same_site: :lax }
    end

    locale = cookies[:locale]
    I18n.locale = ALLOWED_LOCALES.include?(locale) ? locale : I18n.default_locale
  end
end
