# To deliver this notification:
#
# NewToolNotifier.with(record: @post, message: "New post").deliver(User.all)

class NewToolNotifier < ApplicationNotifier
  bulk_deliver_by :slack do |config|
    config.url = ENV["SLACK_WEBHOOK_URL"]
          config.json = -> {
          {
            text: slack_message
          }
        }
      end



      def slack_message
        "New tool in your garage called (#{params[:tool].name}), The serial number is (#{params[:tool].serial_number}), and current status is set to (#{params[:tool].status})"
      end
end
