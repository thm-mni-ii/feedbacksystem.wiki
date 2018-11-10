Welcome to the submissioncheck wiki!

# API Overview

| URL                 | Method  |Parameters                                 | _Description_  |
| -------------       |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login       | POST    | username, password | Perform CAS Login, answers with true or false and sends a JWT and store user information on local DB.|
|~~/api/v1/check~~        | ~~POST~~    |   ~~data, jwt_token~~   | ~~Send `data` to SecretToken Service. Return if it worked.~~|
| /api/v1/courses | GET      |    jwt_token | Gives all Courses one is assigned to by his JWT|
| /api/v1/courses | POST      |    name, description, jwt_token | NOT IMPLEMENT YET: Create a course|
| /api/v1/courses/:id | GET      |    jwt_token | detailed course information |
| /api/v1/tasks/:id/result | GET      |    jwt_token | for a given task_id (`id`) the saved results get printed |
| /api/v1/tasks/:id/submit | POST      | data, jwt_token | submit a solution for a given task_id (`id`), former `CheckController` which is deprecated now. |
| /api/v1/tasks/:id/ | GET      | jwt_token | get task details for a given task_id (`id`) |
