import 'package:dartz/dartz.dart';
import 'package:kashop/core/errors/server_failure.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentLauncherService {
  const PaymentLauncherService();

  Future<Either<Failure, Unit>> openCheckout(String url) async {
    try {
      final opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );

      return opened
          ? const Right(unit)
          : Left(ServerFailure('ما قدرنا نفتح صفحة الدفع.'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}