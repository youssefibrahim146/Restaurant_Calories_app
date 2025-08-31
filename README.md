### Project Setup

1.  **Install dependencies.**
    Run the following command to get all the required packages:
    ```bash
    flutter pub get
    ```

2.  **Get your local IP address.**
    Open a terminal or command prompt and run the following command to find your IPv4 address:
    ```bash
    ipconfig
    ```

3.  **Update the IP address in the project.**
    Open the file `lib/core/helpers/constants.dart` and update the `ipAddress` variable with your IPv4 address.

4.  **Run the build runner.**
    In your terminal, run the following command to generate the necessary files:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
