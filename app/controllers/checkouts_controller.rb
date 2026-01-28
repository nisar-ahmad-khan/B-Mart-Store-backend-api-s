    class CheckoutsController < ApplicationController
      before_action :authenticate_user!

      def create
        product = Product.find(params[:id])
        qty = params[:qty].to_i

        session = Stripe::Checkout::Session.create(
          payment_method_types: ['card'],
          line_items: [{
            price_data: {
              currency: 'usd',
              product_data: {
                name: product.name
              },
              unit_amount: (product.price * 100).to_i
            },
            quantity: qty
          }],
          mode: 'payment',
          success_url: "https://www.wwe.com",
          cancel_url: "https://www.w3school.com"
        )

        render json: { checkout_url: session.url }, status: :ok
      rescue Stripe::StripeError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end
    end
