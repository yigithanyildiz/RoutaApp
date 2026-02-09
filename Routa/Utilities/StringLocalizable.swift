//
//  StringLocalizable.swift
//  Routa
//
//  Created on 2024-12-04
//

import Foundation

extension String {
    /// Returns the localized string for the given key
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }

    /// Returns the localized string with format arguments
    func localized(with arguments: CVarArg...) -> String {
        return String(format: NSLocalizedString(self, comment: ""), arguments: arguments)
    }
}

// MARK: - Localization Keys
struct LocalizationKeys {

    // MARK: - Auth
    struct Auth {
        static let signIn = "auth.signIn"
        static let createAccount = "auth.createAccount"
        static let continueAsGuest = "auth.continueAsGuest"

        struct Tab {
            static let login = "auth.tab.login"
            static let signup = "auth.tab.signup"
        }

        struct Field {
            static let fullName = "auth.field.fullName"
            static let email = "auth.field.email"
            static let password = "auth.field.password"
        }

        struct Placeholder {
            static let fullName = "auth.placeholder.fullName"
            static let email = "auth.placeholder.email"
            static let password = "auth.placeholder.password"
        }

        static let passwordHint = "auth.passwordHint"
        static let terms = "auth.terms"
        static let privacy = "auth.privacy"
        static let acceptTerms = "auth.acceptTerms"
        static let tagline = "auth.tagline"

        struct Welcome {
            static let header = "auth.welcome.header"
            static let subtitle = "auth.welcome.subtitle"
        }

        struct WelcomeBack {
            static let header = "auth.welcomeBack.header"
            static let subtitle = "auth.welcomeBack.subtitle"
        }

        struct Error {
            static let fullNameRequired = "auth.error.fullNameRequired"
            static let invalidEmail = "auth.error.invalidEmail"
            static let passwordTooShort = "auth.error.passwordTooShort"
            static let acceptTerms = "auth.error.acceptTerms"
            static let emailInUse = "auth.error.emailInUse"
            static let wrongEmail = "auth.error.wrongEmail"
            static let wrongPassword = "auth.error.wrongPassword"
            static let signUpFailed = "auth.error.signUpFailed"
            static let signInFailed = "auth.error.signInFailed"
            static let googleSignInFailed = "auth.error.googleSignInFailed"
        }

        struct Social {
            static let continueWith = "auth.social.continueWith"
        }

        struct Success {
            static let registered = "auth.success.registered"
            static let signedIn = "auth.success.signedIn"
            static let welcome = "auth.success.welcome"
        }

        struct Loading {
            static let creating = "auth.loading.creating"
            static let signingIn = "auth.loading.signingIn"
        }
    }

    // MARK: - Common
    struct Common {
        static let cancel = "common.cancel"
        static let close = "common.close"
        static let ok = "common.ok"
        static let clear = "common.clear"
        static let apply = "common.apply"
        static let clearFilters = "common.clearFilters"
        static let delete = "common.delete"
        static let error = "common.error"
    }

    // MARK: - Search
    struct Search {
        static let placeholder = "search.placeholder"
        static let popularDestinations = "search.popularDestinations"
        static let filters = "search.filters"
        static let recentSearches = "search.recentSearches"

        struct Category {
            static let all = "search.category.all"
            static let historical = "search.category.historical"
            static let beach = "search.category.beach"
            static let nature = "search.category.nature"
        }

        struct Empty {
            static let title = "search.empty.title"
            static let subtitle = "search.empty.subtitle"
        }

        struct Error {
            static let title = "search.error.title"
            static let tryAgain = "search.error.tryAgain"
        }

        struct NoResults {
            static let title = "search.noResults.title"
        }

        struct Filter {
            static let category = "search.filter.category"
            static let country = "search.filter.country"
            static let sorting = "search.filter.sorting"
        }
    }

    // MARK: - Home
    struct Home {
        static let greeting = "home.greeting"
        static let subtitle = "home.subtitle"
    }

    // MARK: - Random
    struct Random {
        static let title = "random.title"
        static let subtitle = "random.subtitle"
        static let view = "random.view"
        static let suggestAnother = "random.suggestAnother"
    }

    // MARK: - Route
    struct Route {
        static let create = "route.create"
        static let subtitle = "route.subtitle"
        static let travelDuration = "route.travelDuration"
        static let budgetType = "route.budgetType"
        static let numberOfPeople = "route.numberOfPeople"
        static let estimatedBudget = "route.estimatedBudget"
        static let total = "route.total"
        static let dailyPerPerson = "route.dailyPerPerson"
        static let creating = "route.creating"
        static let createButton = "route.createButton"
        static let day = "route.day"
        static let generated = "route.generated"
        static let totalBudget = "route.totalBudget"
        static let accommodation = "route.accommodation"
        static let food = "route.food"
        static let transportation = "route.transportation"
        static let activity = "route.activity"
        static let placesToVisit = "route.placesToVisit"
        static let foodRecommendations = "route.foodRecommendations"
    }

    // MARK: - Destination
    struct Destination {
        static let overview = "destination.overview"
        static let places = "destination.places"
        static let accommodation = "destination.accommodation"
        static let travelTips = "destination.travelTips"
        static let temperature = "destination.temperature"
        static let bestTime = "destination.bestTime"
        static let currency = "destination.currency"
        static let about = "destination.about"
        static let climateInfo = "destination.climateInfo"
        static let bestVisitTime = "destination.bestVisitTime"
        static let popularPlaces = "destination.popularPlaces"
        static let accommodationOptions = "destination.accommodationOptions"
    }

    // MARK: - Map
    struct Map {
        static let showAllPlaces = "map.showAllPlaces"
        static let showCenter = "map.showCenter"
        static let getDirections = "map.getDirections"
    }

    // MARK: - Login Prompt
    struct LoginPrompt {
        struct Default {
            static let title = "loginPrompt.default.title"
            static let message = "loginPrompt.default.message"
        }

        struct Favorites {
            static let title = "loginPrompt.favorites.title"
            static let message = "loginPrompt.favorites.message"
        }

        struct RouteSave {
            static let title = "loginPrompt.routeSave.title"
            static let message = "loginPrompt.routeSave.message"
        }

        struct Profile {
            static let title = "loginPrompt.profile.title"
            static let message = "loginPrompt.profile.message"
        }
    }

    // MARK: - Profile
    struct Profile {
        static let statistics = "profile.statistics"
        static let achievements = "profile.achievements"
        static let trips = "profile.trips"
        static let countries = "profile.countries"
        static let reviews = "profile.reviews"
        static let badges = "profile.badges"
        static let user = "profile.user"
        static let guestUser = "profile.guestUser"
        static let noBio = "profile.noBio"
        static let edit = "profile.edit"
        static let deleteAccount = "profile.deleteAccount"
    }

    // MARK: - Settings
    struct Settings {
        static let title = "settings.title"
        static let notifications = "settings.notifications"
        static let help = "settings.help"
        static let about = "settings.about"
    }

    // MARK: - About
    struct About {
        static let worldDiscovery = "about.worldDiscovery"
        static let features = "about.features"
        static let smartRoutes = "about.smartRoutes"
        static let smartRoutesDescription = "about.smartRoutes.description"
        static let favoritePlaces = "about.favoritePlaces"
        static let favoritePlacesDescription = "about.favoritePlaces.description"
        static let budgetFriendly = "about.budgetFriendly"
        static let budgetFriendlyDescription = "about.budgetFriendly.description"
        static let modernDesign = "about.modernDesign"
        static let modernDesignDescription = "about.modernDesign.description"
        static let contact = "about.contact"
        static let company = "about.company"
        static let companyName = "about.companyName"
        static let location = "about.location"
        static let locationValue = "about.locationValue"
        static let madeWithLove = "about.madeWithLove"
        static let byTravelEnthusiasts = "about.byTravelEnthusiasts"
        static let copyright = "about.copyright"
        static let rightsReserved = "about.rightsReserved"
    }

    // MARK: - Privacy
    struct Privacy {
        static let title = "privacy.title"
        static let dataCollection = "privacy.dataCollection"
        static let dataUsage = "privacy.dataUsage"
        static let dataProtection = "privacy.dataProtection"
    }

    // MARK: - Terms
    struct Terms {
        static let title = "terms.title"
        static let generalRules = "terms.generalRules"
        static let userResponsibilities = "terms.userResponsibilities"
    }

    // MARK: - Onboarding
    struct Onboarding {
        static let preparingAdventure = "onboarding.preparingAdventure"
        static let getStarted = "onboarding.getStarted"
        static let `continue` = "onboarding.continue"
        static let skip = "onboarding.skip"
    }
}
