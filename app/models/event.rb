class Event < ApplicationRecord
  broadcasts_refreshes_to ->(event) { :events }
end
