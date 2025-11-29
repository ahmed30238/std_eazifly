import '../../presentation/view/subscription_details_view/widgets/imports.dart';

enum SessionType {
  oneToMany(requestValue: "one_to_many"),
  oneToOne(requestValue: "one_to_one");

  final String requestValue;

  const SessionType({required this.requestValue});

  String localizedTitle(BuildContext context) {
    var lang = context.loc!;
    switch (this) {
      case SessionType.oneToMany:
        return lang.oneToMany;
      case SessionType.oneToOne:
        return lang.oneToOne;
    }
  }
}
