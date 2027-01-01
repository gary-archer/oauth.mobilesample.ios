# iOS OAuth Mobile Sample

[![Codacy Badge](https://api.codacy.com/project/badge/Grade/1cb3653653ea4a82925fe44dd0d14f7a)](https://app.codacy.com/gh/gary-archer/oauth.mobilesample.ios?utm_source=github.com&utm_medium=referral&utm_content=gary-archer/oauth.mobilesample.ios&utm_campaign=Badge_Grade)

## Overview

A demo iOS app, secured with OAuth and OpenID Connect:

- The app uses the AppAuth pattern to implement a code flow with PKCE.
- The app receives the login response in the most secure way, using a claimed HTTPS scheme handler.

## Views

The app provides basic navigation between views, to render fictional investment resources.  
Its data is returned from an internet investments API that uses OAuth claims-based authorization.  
The app uses user attributes from both the OpenID Connect userinfo endpoint and its API.  

<img src="images/views.jpg" alt="Mobile Views" style="width: 50%;" />

## Local Development Quick Start

### Prerequisites

Your local computer must have the following tools:

- Xcode

### Run the Code

Open the app in Xcode and run the app on a simulator.  
Run a login in an `AsWebAuthenticationSession`, so that the app cannot access the user's credentials:  

<img src="images/login.jpg" alt="Login Screen" style="width: 50%;" />

You can sign in to the app using my AWS Cognito test account:

```text
- User: guestuser@example.com
- Password: GuestPassword1
```

## Programming Languages

* The app's code uses Swift and its views use SwiftUI.

## Cloud Infrastructure

AWS S3 and Cloudfront provide HTTPS internet URLs for the following app resources:

- A deep linking asset file to enable login responses to use claimed HTTPS schemes.  
- An external web page for the login redirect URI, for reliable response handling and password autofill.
- An external web page for the post logout redirect URI, for reliable response handling.

## Further Information

- The [iOS App](https://github.com/gary-archer/oauth.blog/tree/master/public/posts/ios-code-sample-overview.mdx) posts explain the setup and OAuth integration.  
- The [API Journey - Client Side](https://github.com/gary-archer/oauth.blog/tree/master/public/posts/api-journey-client-side.mdx) post provides details on reliability behaviors.  
