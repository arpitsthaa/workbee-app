Workbee Mobile Application Development Report

CIS099-2 Mobile Application Development
Assessment 2

Group name
Workbee

Group members
Arpit. Add full name and university identification number.
Anisha. Add full name and university identification number.

Report status
This is a project based draft prepared from the Workbee source code and the supplied report template. Before submission, both students must check it against the current assignment brief and replace each student action required note with accurate project evidence.

Table of contents

1. List of group members
2. Introduction and overview
3. Task description
4. Project plan and schedule
5. Project background and problem
6. Proposed solution
7. Aims and objectives
8. Scope
9. Constraints and risks
10. Technology choices and resources
11. Methodology
12. Stakeholders and requirements analysis
13. Design
14. Development and implementation
15. Testing
16. App evaluation
17. App store optimisation and marketing
18. Group roles and responsibilities
19. Discussion and personal reflections
20. Conclusion
21. References
22. Appendix

1. List of group members

The project was completed as group work by Arpit and Anisha. The project files show the finished product but do not prove which student wrote each part. For that reason, the contribution descriptions and personal reflections later in this report must be completed by the students themselves.

Student one
Name. Arpit. Add full legal name.
University identification number. Add number.
Role. Add the role agreed by the group.

Student two
Name. Anisha. Add full legal name.
University identification number. Add number.
Role. Add the role agreed by the group.

2. Introduction and overview

Workbee is a mobile application project that brings students and businesses together around work opportunities called gigs. A student can use the student part of the app to browse opportunities and manage work. A business can use the business part to create and manage gigs and review project activity.

The mobile app is built with Flutter. It communicates with a separate web server built with Django and Django REST Framework. The server provides application programming interfaces for users, students, businesses, and marketplace activity. This report describes the project using the source code available in the Workbee repository.

The project contains separate screens for student and business accounts, as well as account creation and sign in. The student screens include gig browsing, project details, a work area, a profile, and a student passport. The business screens include a dashboard, gig management, gig creation and editing, project management, profile editing, and a payment screen. The presence of a screen does not by itself prove that an external payment service is connected.

3. Task description

The task was to plan and develop a mobile application for a defined group of users. Workbee addresses students looking for work opportunities and businesses that need to share opportunities and manage applicants or project activity. The app provides a mobile front end and a backend service so that the two types of account can use different parts of the product.

The application separates student and business registration and uses the account role to identify the type of user. After signing in, a user can access the screens intended for that role. The mobile app sends requests to the backend for account and marketplace operations.

Student action required. Check the current assessment brief and add its exact task wording, submission requirements, and any individual assessment rules. The supplied template is from the 2021 to 2022 academic year and may not match the current brief.

4. Project plan and schedule

The repository does not include a dated project plan or a record of who completed each task. The following order describes a sensible development sequence based on the product structure. It is not a claim about the actual dates or division of work.

First, agree on the problem, users, and main features.
Second, design the student and business journeys.
Third, create the mobile application screens and shared interface elements.
Fourth, create the backend accounts, data models, and application interfaces.
Fifth, connect the mobile screens to the backend and handle saved login information.
Sixth, test the main journeys, fix problems, and review the result.
Seventh, prepare the report, screenshots, references, and final submission.

Student action required. Replace this sequence with the real schedule. Add the start and finish dates, important milestones, task owners, and any changes to the original plan. Use meeting notes, version history, or another project record where available.

5. Project background and problem

Students may want work experience that fits around their studies. Local businesses may have short tasks or projects but no simple way to share them with students. If students and businesses use separate channels, finding suitable opportunities and keeping track of interest can take extra time.

Workbee is designed to give these users one mobile place to interact. Students can browse gigs and see project information. Businesses can create and manage gigs through their own part of the app. Keeping the two user roles in one product gives the group a clear way to organise these related journeys.

This is the problem the app is intended to address. The project repository does not contain interview notes, survey results, or other evidence that measures how common this problem is. The group should add real research before making claims about the needs of local students or businesses.

6. Proposed solution

The proposed solution is a mobile app supported by a web backend. Users create an account as a student or business. The mobile app then presents screens for that type of account. It uses web requests to exchange information with the backend, while the backend stores and processes application data.

The student experience includes browsing gigs, opening project details, viewing personal work, and maintaining a profile. A student passport screen is also present in the project. The business experience includes posting and editing gigs, reviewing gig and project activity, and maintaining a business profile. A payment screen is present, but the project files inspected for this report do not confirm a live payment provider or successful payment processing.

7. Aims and objectives

Aims

The main aim was to develop a mobile platform that helps students find work opportunities and helps businesses share and manage those opportunities.

A second aim was to create separate, understandable experiences for students and businesses while sharing one backend.

Objectives

The project objectives were:

To provide separate registration and account access for students and businesses.
To help students browse gigs, view project details, and manage their work and profile.
To help businesses create and manage gigs and review project activity.
To connect the mobile app to the backend and test the main user journeys.

The first three objectives are reflected in the available screens and backend structure. The repository alone does not confirm that every feature works in a running environment. The final objective needs end to end test evidence.

8. Scope

The project scope includes an Android mobile application, account registration and sign in, student and business roles, student and business screens, and communication with a Django backend through web requests. The mobile project also includes local storage support, shared interface components, and a helper for opening web links.

The front end is configured as a Flutter project. Its Android application manifest identifies the app as WorkBee. The available project configuration enables Android and includes assets for the Workbee logo and QR image. The source also contains an iOS setting in the launcher icon configuration, but this alone does not show that an iOS version was tested or released.

The project should not be described as a complete commercial service unless the group has evidence for deployment, security review, payment processing, live users, and ongoing support. No such evidence is included in the repository material reviewed for this report.

9. Constraints and risks

Constraints

The project has two main parts, a mobile app and a backend. Both parts need to be configured and available for journeys that depend on server data. A change to an API may require a matching change in the mobile client.

The application needs a network connection for requests to the backend. A slow or unavailable server may prevent a user from loading or updating information. The mobile project includes caching support, but the exact offline behaviour should be tested before it is described as a user feature.

The source code does not provide a dated project schedule, user research results, a complete test report, or a confirmed record of individual work. These are report evidence gaps rather than app features.

Risks and responses

Risk. The backend address or database settings may be wrong. Response. Check the configuration for each environment and test the health endpoint before using the app.

Risk. A user may see an error when the network or server is unavailable. Response. Test loss of connection and show a clear message that explains whether the user should retry.

Risk. The student and business interfaces may show the wrong information to a user. Response. Test each account role separately and confirm that each role can access only its intended actions.

Risk. Account information may be exposed if it is not handled carefully. Response. Keep production credentials outside source code, use secure connections in deployment, and review access rules and stored information.

Risk. A planned feature may appear complete because a screen exists, even though its backend operation is not connected. Response. Test each feature from the mobile app through to the backend and record the observed result.

The responses above are recommendations. The group should add the risks it actually identified and the actions it actually took.

10. Technology choices and resources

Technology choices

Flutter and Dart are used for the mobile application. Flutter allows the project to build an interface from reusable widgets and to organise features into screens. The source includes separate page files for student and business features and shared widgets for repeated interface elements.

Django is used for the backend. Django provides the server structure, account support, and data management used by the project. Django REST Framework is included to provide web API features that the Flutter app can call.

The backend uses token authentication through Django REST Framework. The mobile code includes an authentication client and a token service. The token service uses shared preferences to keep local settings between app launches. The group should test how tokens are stored, removed, and protected on the target device.

The backend configuration can use a PostgreSQL database when a database address is provided through an environment setting. Otherwise, it uses SQLite. This lets the project use a simple local database during development and a different database configuration when deployed. The group should state which database was actually used for its tests and final demonstration.

The mobile app uses the HTTP package to send web requests. It also includes a cache service and a link opening package. The project uses Android as its configured mobile platform. A health endpoint is available on the backend to report whether the service is responding.

The technology choices fit a project where a mobile interface needs to communicate with a separate service. They also divide the work into clear front end and backend areas. This report does not claim that the chosen technologies are better than all alternatives. A fair comparison would need to record the options considered and the group's reasons for selecting them.

Required resources

Software resources include Flutter and Dart, the Django and Django REST Framework packages, a database, an Android testing device or emulator, and a code editor. The project configuration files identify the main application packages.

Hardware resources include a computer capable of running the development tools and an Android phone or emulator for testing. Add the exact devices used by the group.

Graphics include the Workbee logo, application icon, and other visual assets used in the mobile application. The mobile project includes a logo image and QR image. Add a list of any other assets and identify their creator or source.

11. Methodology

The project follows a feature based development approach. The source is divided into mobile screens, API clients, models, helpers, and shared services. The backend is divided into Django applications for users, students, businesses, and marketplace activity. This separation helps the group locate the code for different areas of the product.

A useful working cycle for the project is to choose a user need, build the screen and backend behaviour, connect the two parts, then test the complete journey. Testing only the screen is not enough when the feature depends on server data. The group should confirm that information is sent, saved, and shown correctly.

The repository does not contain a project diary or evidence that a specific development process was followed. Student action required. Describe how the group planned tasks, reviewed code, shared changes, handled decisions, and managed deadlines. Include only methods that the group actually used.

12. Stakeholders and requirements analysis

Stakeholders

Students are the main users of the student area. They need a way to find and understand available gigs and to manage information about their work and profile.

Businesses are the main users of the business area. They need a way to present opportunities and manage gig and project activity.

The project team includes Arpit and Anisha. The group is responsible for making the app usable, keeping the report accurate, and recording who completed each contribution.

The course lecturer and assessor are stakeholders because they evaluate the project against the assessment brief. If the project is used beyond the course, business owners, students, and anyone responsible for operating the backend will also have an interest in its reliability and privacy.

Target users

The intended student user is a person who wants to find work opportunities and can use an Android mobile app. The intended business user is a person who wants to share or manage work opportunities for a business. These are project assumptions based on the app's account roles and screens. They are not a measured description of real users.

Primary research

No primary research evidence was found with the project files reviewed for this draft. This report therefore does not claim that students or businesses were interviewed or surveyed.

Student action required. If the group conducted research, describe the method, number and type of participants, questions asked, date, and main findings. Keep the results anonymous where appropriate and include the research materials in the appendix. If no research was carried out, state that honestly and explain how future research could improve the app.

Personas, scenarios, and use cases

The following are example personas made from the intended user roles. They are design tools, not real people and not the result of interviews.

Example student persona. A student wants to find a suitable gig without searching many separate channels. The student needs clear details before deciding whether to apply.

Example business persona. A business representative wants to publish a gig and keep track of the people and project activity connected to it.

Student scenario. The student signs in, opens the gig browsing screen, chooses an opportunity, reads the project details, and uses the available app actions to manage work.

Business scenario. The business user signs in, opens the gig management area, creates or edits an opportunity, and checks project activity.

These scenarios should be checked against the actual implemented behaviour. Do not write that a user can apply, message, accept, or complete payment unless that action exists and has been tested.

Market research and competitor analysis

No competitor comparison or market research notes were found in the repository. This report does not invent competitor features, prices, or market size.

Student action required. Choose relevant services that students or local businesses might already use. Compare only information that can be verified from current sources. Useful comparison points include the user group, how opportunities are found, how applications are handled, mobile support, and any fees. Record the date and source of each finding. Explain what Workbee can learn from the comparison.

Functional requirements

Requirement one. The system should allow a student to create a student account.
Requirement two. The system should allow a business to create a business account.
Requirement three. A registered user should be able to sign in.
Requirement four. A student should be able to open student pages such as gig browsing and project details.
Requirement five. A student should be able to view their work and profile pages.
Requirement six. A business should be able to open business pages for gig and project management.
Requirement seven. A business should be able to create and edit gig information through the available app screens.
Requirement eight. The mobile app should communicate with the backend through its API clients.

These requirements are based on screens and code areas present in the project. The group must test each requirement and record the actual outcome. The report should not treat a screen as proof that the complete operation works.

Operational and non functional requirements

The mobile app should start on a supported Android device and display the correct account journey.
The backend should respond to requests made by the mobile app.
The system should protect account access through sign in and role based behaviour.
The app should provide a clear response when a request fails.
The mobile and backend configuration should allow development and deployment settings to be kept separate.

These are project requirements and evaluation goals. The group should confirm which ones were implemented and add measurable results where possible.

Usability requirements

The main actions should be easy to find.
Student and business users should be able to recognise which part of the app they are using.
Forms should use labels that explain what information is needed.
The app should give clear feedback after a user action or when something goes wrong.
Text and controls should be readable on the devices used for testing.

The project includes separate role based pages and shared interface components. The usability requirements above should be checked with real users or a consistent test plan before being reported as achieved.

13. Design

The app uses different screen areas for students and businesses. This keeps the tasks for each user group separate while allowing common elements, such as app bars and status labels, to be reused. The code includes reusable cards for student projects, business projects, and applicants, along with shared status and profile widgets.

The design is organised around the user's role and task. A student can enter the gig browsing and work areas. A business can enter the dashboard and gig management areas. Separate registration screens support the two account types.

The project files include a Workbee logo and QR image. The source tree does not provide a complete record of the design process, an approved prototype, or design feedback. The group should add original screen captures and explain how each design supports its user.

Figure one. Add a screenshot of the student dashboard. Explain what the main choices allow a student to do.

Figure two. Add a screenshot of gig browsing and project details. Explain how a student finds and understands an opportunity.

Figure three. Add a screenshot of the business dashboard or gig management screen. Explain how a business manages its opportunities.

Figure four. Add a simple diagram of the mobile app, API, backend, and database. Create it from the actual deployment configuration.

Use screenshots from the actual app. Remove test accounts, personal information, and secret values before including images in the report.

14. Development and implementation

Mobile application

The mobile application is stored in the workbee frontend project. The main entry point starts the Flutter app. Page code is grouped into authentication, student, and business areas. This organisation makes the main journeys easier to find and change.

The authentication area contains a splash screen, sign in, student registration, and business registration. The student area contains screens for browsing gigs, viewing project details, managing work, and editing or viewing profiles. The business area contains a dashboard, gig list, gig creation and editing, project management, profile editing, and payment screen.

API client files separate the mobile requests for authentication, student features, and business features. Shared models describe data used by the mobile app. Constants keep values such as colours and the API address in a common place. The token and cache services handle local app information. These details are based on the source structure and should be checked against the version presented during assessment.

Backend

The backend is stored in the workbee backend project and uses Django. The settings file registers Django REST Framework, token authentication, and the application areas for users, students, businesses, and marketplace activity.

The user model uses email as the account name and includes student, business, and admin roles. Shared profile fields include a person's name, college or university, and location. The project has API routes for user, student, and business areas, and includes a health endpoint that reports service status.

The backend can use SQLite when no database address is configured. When a database address is supplied through the environment, the settings configure a database through the database URL package. The example environment file names PostgreSQL as the expected hosted database type. The group must confirm which configuration was used for its demonstration.

Connection and data flow

The mobile app sends requests through its API client files. The backend receives requests through its URL routes and processes them using the appropriate application code. Data is stored in the configured database. The mobile project includes local token and cache services, but the exact data cached and how long it remains available should be confirmed from the running app.

The backend also includes a health endpoint. A successful response from that endpoint can show that the backend is reachable, but it does not prove that every registration, gig, project, or profile operation works.

15. Testing

Testing is needed at more than one level. A screen can look correct while the server request fails, so the complete user journey should be tested from the mobile app through to the backend.

The repository contains a Flutter widget test file. The backend applications also contain test files. The existence of these files does not establish that the main Workbee features have been tested. The project files reviewed for this report do not contain a completed test results table or a user testing record.

Suggested test cases

Test one. Create a student account with valid information. Expected result. The account is created and the user can sign in as a student.

Test two. Create a business account with valid information. Expected result. The account is created and the user can sign in as a business.

Test three. Sign in with an incorrect password. Expected result. Access is refused and a clear message is shown.

Test four. Open the student gig browsing page. Expected result. The page loads the available information or clearly explains that it cannot load.

Test five. Open a gig and view its details. Expected result. The correct details are shown for the selected gig.

Test six. Create or edit a gig as a business. Expected result. The saved information appears when the business views the gig again.

Test seven. Try to use a business action with a student account. Expected result. The action is unavailable or refused.

Test eight. Disconnect the network during a request. Expected result. The user sees clear feedback and can recover without losing unrelated information.

The expected results above are a proposed test plan, not completed results.

Student action required. Run the tests on the final version. Add the test date, device or emulator, app build, test data type, actual result, pass or fail, and defect details. Do not claim a test passed unless it was performed and its result was recorded.

16. App evaluation

The application has a clear project purpose and separate screens for student and business tasks. The mobile and backend code are separated, and the source is grouped into feature areas. These are strengths visible from the project structure.

The current evidence does not establish how easy the app is for new users, how well it performs on different devices, or whether every action works against a deployed backend. The report also does not contain user feedback or a competitor comparison. Therefore, a final claim that the app is successful with its target users would not be supported.

A useful evaluation should use a short task list with students and business users. Ask each participant to complete realistic tasks, record where they hesitate, and ask what they would change. Do not collect unnecessary personal information. Report the number and type of participants, the tasks, the observations, and the changes made. If user evaluation was not possible, explain that limit and evaluate the app against the requirements and test results instead.

17. App store optimisation and marketing

Workbee can be presented as a mobile service that helps students discover work opportunities and helps businesses share gigs. Its main message should be short and clear. The title, screenshots, and description should explain the benefit to each user group without promising features that are not available.

Possible marketing steps include sharing the app with university societies, student support services, and local businesses. A demonstration could show how a student browses a gig and how a business manages an opportunity. The group could also collect feedback from early users and use it to improve the app.

The source tree contains an Android app label, launcher icon configuration, logo asset, and QR image. These assets can support a store listing or a demonstration, but the repository does not prove that an app store listing has been published.

Student action required. Add the final app name, short description, keywords, intended audience, screenshot plan, and launch channels. Check the current store rules before claiming that the app is ready for publication.

18. Group roles and responsibilities

The group has two members, Arpit and Anisha. The current repository does not identify which member completed each feature. The table below must be completed honestly by both students.

Arpit
Role. Add the agreed role.
Tasks completed. List the features, research, design, testing, or writing Arpit personally completed.
Evidence. Name relevant commits, files, meeting notes, or other work records.

Anisha
Role. Add the agreed role.
Tasks completed. List the features, research, design, testing, or writing Anisha personally completed.
Evidence. Name relevant commits, files, meeting notes, or other work records.

Shared tasks
List work that both students completed together, such as planning, integration, review, testing, or preparing the final submission. Do not give both students credit for a task that only one person completed.

19. Discussion and personal reflections

Group discussion

Workbee combines a mobile client and a backend service. This structure supports separate student and business features, but it also means that both parts must agree on the information exchanged. A feature is complete only when the screen, request, backend behaviour, and result shown to the user work together.

The project structure shows an effort to separate screens, API clients, models, and backend applications. This makes the code easier to navigate as features grow. The project would benefit from a dated plan, consistent test evidence, and user feedback. These records would make it easier to explain why design decisions were made and which requirements were met.

The group should discuss the real challenges it faced, such as connecting the mobile app to the backend, resolving errors, managing time, or agreeing on design. Add specific examples and explain what the group changed as a result. The repository alone cannot show which challenges occurred or how the students worked together.

Personal reflection by Arpit

Student action required. Arpit should write this section in his own words. Describe the work he personally completed, one difficulty he faced, how he responded, what he learned, and what he would do differently next time. Use a real example from the project.

Personal reflection by Anisha

Student action required. Anisha should write this section in her own words. Describe the work she personally completed, one difficulty she faced, how she responded, what she learned, and what she would do differently next time. Use a real example from the project.

20. Conclusion

Workbee is a mobile application project for students and businesses. It has separate account journeys and screens for browsing and managing gigs, and it uses a Django backend to support the mobile app. The codebase includes the main building blocks for authentication, student features, business features, marketplace activity, and communication with the server.

The project demonstrates how a mobile app and backend can be organised as connected parts of one product. The main areas to strengthen before submission are evidence of user research, a record of the actual work completed by each student, and test results from the final version. Adding those details will make the report more complete and will keep its claims accurate.

21. References

The following project materials were used to describe the implementation. Add access dates and the exact version details required by the course referencing guide.

Workbee project source code. Flutter mobile application, including page, client, model, and service files.

Workbee project source code. Django backend, including settings, user model, application routes, and feature code.

Flutter project. Flutter and Dart documentation. Official documentation for the mobile application framework and language.

Django Software Foundation. Django documentation. Official documentation for the backend framework.

Django REST Framework. Django REST Framework documentation. Official documentation for the API toolkit and token authentication.

Student action required. Add references for any market research, competitor information, user research methods, images, or claims from external sources used in the final report. Use the Harvard format required by the current course guide. Cite sources in the report where their information is used.

22. Appendix

Appendix A. Project evidence

Add clear screenshots of the final app screens and label each one. Include only images that relate to features described in the report. Remove personal data and test credentials.

Appendix B. User research and evaluation

If the group conducted interviews, surveys, or user tests, add the questions, anonymised results, and analysis here. Do not add made up responses. If no research took place, say so in the report.

Appendix C. Test results

Add the completed test cases, actual outcomes, dates, devices, and any defects found. Include evidence where permitted by the assessment brief.

Appendix D. Code

The supplied template requests commented project code in the appendix. The complete application source already exists in the Workbee repository and is too large to repeat usefully in this report. Check the current assessment brief to confirm whether the full code must be copied into an appendix, submitted as a separate source archive, or linked as project evidence. Include only the code required by the brief and make sure it matches the version that was tested.

Template word count

The supplied template contains 2,235 words when its document body text is counted. This includes repeated cover page text, sample placeholders, and the table of contents. Word counting can vary slightly depending on whether a word processor includes fields, headers, or other document elements.
