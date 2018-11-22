Welcome to the submissioncheck wiki!

# API Overview

_Hint: Parameters are body parameters_

For almost request use a Bearer Token which returns in the `login` header.

| URL                 | Method  |Parameters                                 | _Description_  |
| -------------       |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login       | POST    | username, password | Perform CAS Login, answers with true or false and sends a JWT in the response header and store user information on local DB.|
| /api/v1/courses | GET      |  _no parameter_  | Gives all Courses one is assigned to. One can see his subscription and his courses with edit privileges. |
| /api/v1/courses | POST      |    name, description, standard_task_typ | Create a course, if user is `dozent` or `admin`.|
| /api/v1/courses/:id | GET      |    _no parameter_  | detailed course information,  |
| /api/v1/tasks/:id/result | GET      |    jwt_token | for a given task_id (`id`) the saved results get printed |
| /api/v1/tasks/:id/submit | POST      | data, jwt_token | submit a solution for a given task_id (`id`), former `CheckController` which is deprecated now. |
| /api/v1/tasks/:id/ | GET      | jwt_token | get task details for a given task_id (`id`) |
