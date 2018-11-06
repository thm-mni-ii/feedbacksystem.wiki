Welcome to the submissioncheck wiki!

# API Overview

| URL                 | Method  |Parameters                                 | _Description_  |
| -------------       |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login       | POST    | username, password | Perform CAS Login, answers with true or false and sends a JWT.|
| /api/v1/check        | POST    |   data, jwt_token   | Send `data` to SecretToken Service. Return if it worked. |
| /api/v1/courses | GET      |    jwt_token | Gives all Courses one is assigned to by his JWT|
