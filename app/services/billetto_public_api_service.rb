# billetto public api service / fetches public events from billetto
class BillettoPublicApiService
  include HTTParty
  base_uri Rails.application.credentials.dig(:billetto, :public_url)

  def fetch_events
    api_key = Rails.application.credentials.dig(:billetto, :api_key)
    response = self.class.get("/events", headers: {
      "Api-Keypair" => api_key,
      "accept" => "application/json"
    })

    unless response.success?
      Rails.logger.error("Failed fetching events: #{response.message}")
      raise "API Error: #{response.message}"
    end

    JSON.parse(response.body)["data"]
  end
end
