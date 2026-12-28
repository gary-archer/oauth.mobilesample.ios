import AppAuth
import AuthenticationServices

/*
 * A custom user agent to send a login request with a redirect URI or a logout request with a post logout redirect URI
 * For best usability control, redirect URIs return to external web pages which then invoke claimed HTTPS scheme URIs
 */
class CustomUserAgent: NSObject, OIDExternalUserAgent, ASWebAuthenticationPresentationContextProviding {

    private let configuration: OAuthConfiguration
    private let viewController: UIViewController
    private var webAuthSession: ASWebAuthenticationSession?
    private var externalUserAgentSession: (any OIDExternalUserAgentSession)?

    init(configuration: OAuthConfiguration, viewController: UIViewController) {
        self.configuration = configuration
        self.viewController = viewController
    }

    /*
     * Start the ASWebAuthenticationSession
     */
    func present(_ request: any OIDExternalUserAgentRequest, session: any OIDExternalUserAgentSession) -> Bool {

        guard let requestUrl = request.externalUserAgentRequestURL() else {
            return false
        }

        self.externalUserAgentSession = session

        // Create a web session, where successful responses arrive via the onOpenURL deep link handler
        let webSession = ASWebAuthenticationSession(url: requestUrl, callbackURLScheme: nil) { _, error in
            if let error = error {
                session.failExternalUserAgentFlowWithError(error)
            }
        }

        webSession.presentationContextProvider = self
        self.webAuthSession = webSession
        webSession.start()
        return true
    }

    /*
     * Return the window
     */
    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        return self.viewController.view.window!
    }

    /*
     * Free resources
     */
    func dismiss(animated: Bool, completion: @escaping @Sendable () -> Void) {

        self.webAuthSession?.cancel()
        self.webAuthSession = nil
        completion()
    }

    /*
     * Map the incoming deep link hostname to the external web page hostname the AppAuth library expects
     * Then resume the flow so that the authorization code grant request uses the external web page redirect URI
     */
    func resumeOperation(responseUrl: URL) throws {

        var resumeUrl: String?
        let queryString = responseUrl.query ?? ""

        let loginActivationUri = self.getLoginReactivateUri().lowercased()
        if responseUrl.absoluteString.lowercased().starts(with: loginActivationUri) {
            resumeUrl = "\(self.configuration.redirectUri)?\(queryString)"
        }

        let logoutActivationUri = self.getPostLogoutReactivateUri().lowercased()
        if responseUrl.absoluteString.lowercased().starts(with: logoutActivationUri) {
            resumeUrl = "\(self.configuration.postLogoutRedirectUri)?\(queryString)"
        }

        if resumeUrl != nil {
            try self.externalUserAgentSession!.resumeExternalUserAgentFlow(URL(string: resumeUrl!)!)
        }
    }

    private func getLoginReactivateUri() -> String {
        return "\(self.configuration.deepLinkBaseUrl)/finalmobileapp/oauth/callback"
    }

    private func getPostLogoutReactivateUri() -> String {
        return "\(self.configuration.deepLinkBaseUrl)/finalmobileapp/oauth/logoutcallback"
    }
}
