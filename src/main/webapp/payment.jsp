<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Food Ordering System - Payment</title>

    <!-- Razorpay Checkout -->
    <script src="https://checkout.razorpay.com/v1/checkout.js"></script>
    
    <style>
      * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
            background: #f5f7fa;
        }

        .payment-container {
            text-align: center;
            background: white;
            padding: 40px 60px;
            border-radius: 15px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
        }

        .payment-container h2 {
            margin-bottom: 15px;
            font-size: 28px;
            color: #222;
        }

        .payment-container p {
            font-size: 16px;
            color: #666;
        }

        .loader {
            width: 45px;
            height: 45px;
            margin: 0 auto 20px;
            border: 5px solid #ddd;
            border-top: 5px solid #3399cc;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            100% {
                transform: rotate(360deg);
            }
        }
    </style>

</head>

<body>

    <div class="payment-container">

        <div class="loader"></div>

        <h2>Processing Payment...</h2>

        <p>
            Please wait. Razorpay payment window will open automatically.
        </p>

    </div>


<script>

    // =========================================================
    // GET DATA FROM SERVER
    // =========================================================

    var razorpayOrderId =
        "<%= request.getAttribute("orderId") %>";

    var amount =
        "<%= request.getAttribute("amount") %>";


    // =========================================================
    // RAZORPAY OPTIONS
    // =========================================================

    var options = {

        key:
            "<%= util.RazorpayConfig.KEY_ID %>",

        /*
         * Razorpay expects amount in PAISE.
         */
        amount:
            parseInt(amount) * 100,

        currency:
            "INR",

        order_id:
            razorpayOrderId,

        name:
            "Food Ordering System",

        description:
            "Food Order Payment",


        // =====================================================
        // PAYMENT SUCCESS
        // =====================================================

        handler: function(response) {

            console.log(
                "Payment successful"
            );

            console.log(
                "Payment ID: "
                + response.razorpay_payment_id
            );

            console.log(
                "Order ID: "
                + response.razorpay_order_id
            );

            console.log(
                "Signature: "
                + response.razorpay_signature
            );


            // =================================================
            // CREATE FORM
            // =================================================

            var form =
                document.createElement("form");

            form.method =
                "POST";

            form.action =
                "VerifyPaymentServlet";


            // =================================================
            // PAYMENT ID
            // =================================================

            var paymentId =
                document.createElement("input");

            paymentId.type =
                "hidden";

            paymentId.name =
                "razorpay_payment_id";

            paymentId.value =
                response.razorpay_payment_id;

            form.appendChild(
                paymentId
            );


            // =================================================
            // RAZORPAY ORDER ID
            // =================================================

            var orderId =
                document.createElement("input");

            orderId.type =
                "hidden";

            orderId.name =
                "razorpay_order_id";

            orderId.value =
                response.razorpay_order_id;

            form.appendChild(
                orderId
            );


            // =================================================
            // RAZORPAY SIGNATURE
            // =================================================

            var signature =
                document.createElement("input");

            signature.type =
                "hidden";

            signature.name =
                "razorpay_signature";

            signature.value =
                response.razorpay_signature;

            form.appendChild(
                signature
            );


            // =================================================
            // SUBMIT FORM
            // =================================================

            document.body.appendChild(
                form
            );

            form.submit();
        },


        // =====================================================
        // PAYMENT CANCELLED
        // =====================================================

        modal: {

            ondismiss: function() {

                alert(
                    "Payment cancelled."
                );

                window.location.href =
                    "cart.jsp";
            }
        },


        // =====================================================
        // THEME
        // =====================================================

        theme: {

            color:
                "#3399cc"
        }
    };


    // =========================================================
    // CREATE RAZORPAY OBJECT
    // =========================================================

    var rzp =
        new Razorpay(options);


    // =========================================================
    // PAYMENT ERROR
    // =========================================================

    rzp.on(
        "payment.failed",
        function(response) {

            console.log(
                "Payment failed"
            );

            console.log(
                response.error
            );

            window.location.href =
                "payment-failed.jsp";
        }
    );


    // =========================================================
    // OPEN PAYMENT AUTOMATICALLY
    // =========================================================

    window.onload = function() {

        rzp.open();

    };

</script>

</body>
</html>

