String getPaymentInstructionText(
    String? paymentMethodTitle,
    double amount, {
      String? currency,
    }) {
  final formattedAmount = "${amount.toStringAsFixed(0)} $currency";

  switch (paymentMethodTitle?.toLowerCase()) {
    case 'فودافون كاش':
    case 'vodafone cash':
      return "قم بتحويل مبلغ $formattedAmount عبر فودافون كاش";

    case 'انستاباي':
    case 'instapay':
      return "قم بالدفع بمبلغ $formattedAmount عبر انستاباي";

    case 'اورانج مني':
    case 'orange money':
      return "قم بتحويل مبلغ $formattedAmount عبر اورانج مني";

    case 'اتصالات كاش':
    case 'etisalat cash':
      return "قم بتحويل مبلغ $formattedAmount عبر اتصالات كاش";

    case 'فيزا':
    case 'visa':
    case 'ماستركارد':
    case 'mastercard':
      return "قم بالدفع بمبلغ $formattedAmount عبر البطاقة الائتمانية";

    case 'محفظة الكترونية':
    case 'e-wallet':
      return "قم بالدفع بمبلغ $formattedAmount عبر المحفظة الالكترونية";

    default:
      return "قم بدفع مبلغ $formattedAmount عبر ${paymentMethodTitle ?? 'طريقة الدفع المحددة'}";
  }
}