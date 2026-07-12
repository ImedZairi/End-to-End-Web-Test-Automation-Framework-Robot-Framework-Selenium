from robot.api.deco import keyword
import os
import datetime


class CustomLibrary:

    @keyword
    def create_screenshot_folder(self):
        """
        Creates screenshot directory if it does not exist.
        """

        folder = "screenshots"

        if not os.path.exists(folder):
            os.makedirs(folder)


    @keyword
    def get_current_time(self):

        return datetime.datetime.now().strftime(
            "%Y-%m-%d_%H-%M-%S"
        )


    @keyword
    def log_message(self, message):

        print(message)