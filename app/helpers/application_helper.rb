module ApplicationHelper
  include Pagy::Frontend

  def owned(user, item)
    Ownership.exists? item_id: item, user_id: user
  end

  def owned_with_proof(user, item)
    Ownership.where(item_id: item, user_id: user).joins(:proof_attachment).exists?
  end

  # Like link_to, but for stored external URLs: anything that isn't http(s)
  # becomes "#". Supports both forms:
  #   safe_link_to name, url, **options
  #   safe_link_to url, **options do ... end
  def safe_link_to(*args, **options, &block)
    if block_given?
      link_to(safe_external_url(args.first) || "#", **options, &block)
    else
      name, url = args
      link_to(name, safe_external_url(url) || "#", **options)
    end
  end

  # Returns the URL only if it uses http or https, so stored values like
  # "javascript:..." can never end up in an href.
  def safe_external_url(url)
    uri = URI.parse(url.to_s.strip)
    uri.to_s if uri.is_a?(URI::HTTP) && uri.host.present?
  rescue URI::InvalidURIError
    nil
  end
end
