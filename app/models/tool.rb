class Tool < ApplicationRecord
    validates :name,
    presence: true

    validates :serial_number,
    uniqueness: true,
    numericality: true,
    presence: true

    validates :status,
    presence: true,
    inclusion: { in: %w[in_service out_of_service] }

    after_commit :notify_record_created, on: :create
end

private

  def notify_record_created
        NewToolNotifier.with(tool: self).deliver(User.all)
  end
