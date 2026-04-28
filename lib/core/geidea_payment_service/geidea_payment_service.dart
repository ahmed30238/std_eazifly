import 'package:flutter/rendering.dart';
import 'package:geideapay/geideapay.dart';

final plugin = GeideapayPlugin();

class GeideaService {
  Address billingAddress = Address(
    city: "Riyadh",
    countryCode: "SAU",
    street: "Street 1",
    postCode: "1000",
  );
  Address shippingAddress = Address(
    city: "Riyadh",
    countryCode: "SAU",
    street: "Street 1",
    postCode: "1000",
  );

  CheckoutOptions checkoutOptions = CheckoutOptions(
    123.45,
    "EGP",
    callbackUrl: "https://website.hook/",
    returnUrl: "https://returnurl.com",
    lang: "AR",

    customerEmail: "email@noreply.test",
    merchantReferenceID: "1234",
    paymentIntentId: null,
    paymentOperation: "Pay",
    showAddress: true,
    showEmail: true,
    textColor: const Color(0xFFffffff),
    cardColor: const Color(0xFFff4d00),
    payButtonColor: const Color(0xFFff4d00),
    cancelButtonColor: const Color(0xFF878787),
    backgroundColor: const Color(0xFF2c2222),
  );
}
