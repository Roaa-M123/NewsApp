import '../../../domain/entity/auth_entity/auth_failure_type.dart';
import '../../../domain/entity/news_entity/news_category.dart';
import '../../error/failure.dart';
import '../../validator/auth.dart';
import '../l10n/app_localizations.dart';

/// Turns codes from the core / domain layers into translated text.

extension FailureL10n on Failure {
  String localizedMessage(AppLocalizations l10n) {
    switch (type) {
      case FailureType.noConnection:
        return l10n.errNoConnection;
      case FailureType.timeout:
        return l10n.errTimeout;
      case FailureType.unauthorized:
        return l10n.errUnauthorized;
      case FailureType.rateLimited:
        return l10n.errRateLimited;
      case FailureType.maxResultsReached:
        return l10n.errMaxResults;
      case FailureType.server:
        return l10n.errServer;
      case FailureType.unknown:
        return l10n.errUnknown;
    }
  }
}

extension NewsCategoryL10n on NewsCategory {
  String localizedTitle(AppLocalizations l10n) {
    switch (this) {
      case NewsCategory.general:
        return l10n.titleGeneral;
      case NewsCategory.business:
        return l10n.titleBusiness;
      case NewsCategory.technology:
        return l10n.titleTechnology;
    }
  }

  String localizedTab(AppLocalizations l10n) {
    switch (this) {
      case NewsCategory.general:
        return l10n.tabGeneral;
      case NewsCategory.business:
        return l10n.tabBusiness;
      case NewsCategory.technology:
        return l10n.tabTechnology;
    }
  }
}

extension AuthValidationErrorL10n on AuthValidationError {
  String message(AppLocalizations l10n) {
    switch (this) {
      case AuthValidationError.nameRequired:
        return l10n.valNameRequired;
      case AuthValidationError.nameTooShort:
        return l10n.valNameShort;
      case AuthValidationError.emailRequired:
        return l10n.valEmailRequired;
      case AuthValidationError.emailInvalid:
        return l10n.valEmailInvalid;
      case AuthValidationError.passwordRequired:
        return l10n.valPasswordRequired;
      case AuthValidationError.passwordWeak:
        return l10n.valPasswordWeak;
      case AuthValidationError.confirmRequired:
        return l10n.valConfirmRequired;
      case AuthValidationError.passwordsMismatch:
        return l10n.valPasswordsMismatch;
    }
  }
}

extension AuthFailureTypeL10n on AuthFailureType {
  String message(AppLocalizations l10n) {
    switch (this) {
      case AuthFailureType.wrongCredentials:
        return l10n.authWrongCredentials;
      case AuthFailureType.accountExists:
        return l10n.authAccountExists;
      case AuthFailureType.weakPassword:
        return l10n.authWeakPassword;
      case AuthFailureType.invalidEmail:
        return l10n.authInvalidEmail;
      case AuthFailureType.network:
        return l10n.authNetwork;
      case AuthFailureType.tooManyRequests:
        return l10n.authTooManyRequests;
      case AuthFailureType.unknown:
        return l10n.authUnknown;
    }
  }
}
