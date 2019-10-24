Welcome to the submissioncheck wiki!

# Kafka Communication

**WARNING: New routes but not approved**

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login |POST|username, password|Log yourself in with CAS username and password, but using LDAP (not yet finish but working.| 

Example CALL
````JavaScript
{
	"username":"abc123",
	"password":"superPW"
}

````

Example Answer (JWT in Header!)
````JavaScript
{
	"success":true
}

````



| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login/privacy/check |POST|username|Check if user muss accept privacy policy!| 

Example CALL
````JavaScript
{
	"username":"abc123",
}

````

Example ANSWER
````JavaScript
{
	"success":false (musst accept policy)
}

````



From a submission the SecretTokenChecker gets an extra field via Kafka called `submit_typ`. which can be `file` or `data`. Example
````JavaScript
{
  "fileurl" : "https://localhost:8080/api/v1/tasks/10/files/submissions/132/8a616023206bd2c21a4385570b33aaeb8ec0a481",
  "submit_typ" : "file",
  "userid" : "blastudent",
  "taskid" : "10",
  "submissionid" : "132"
}

````

# API Overview

_Hint: Parameters are body parameters_

For almost request use a Bearer Token which returns in the `login` header.

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/settings/privacy/show |PUT|enable| Only permitted for Admin, he can switch on or off to show a privacy message on first login to feedbacksystem. If true, everyone has to accept this message otherwise he can not login and no data are saved.| 

*Call*
````JavaScript
{
	"enable": false
}
````
*Answer*

````JavaScript
{
    "success": true
}
````
| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/settings/privacy/show |GET|_no parameter_| Only permitted for Admin, he can get the current setting information if a initial privacy message will be shown or not.| 

*Answer*

````JavaScript
{
    "show": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/settings/privacy/text |PUT| which (one of `privacy_text ` or `impressum_text`) , content (is a string)| Only permitted for Admin, he can set the current privacy text, simple a string, should be Markdown in future (is also just string)| 


*Call*
````JavaScript
{
	"which": "privacy_text",
	"content":"T-bone ground round sausage, salami ex nostrud proident frankfurter id flank dolore pork chop.  Bresaola jowl id cupim pariatur. "
}
````
*Answer*

````JavaScript
{
    "success": true
}
````


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/settings/privacy/text |GET| which (one of `privacy_text ` or `impressum_text`) as URI parameter|Everyone can access this privacy texts, the answer is a simple string| 

*Call*
http://localhost:8080/api/v1/settings/privacy/text?which=impressum_text

*Answer*
```
Dolor do pastrami prosciutto spare ribs sunt dolore pariatur beef ribs buffalo porchetta.  Tri-tip ut excepteur officia, ball tip consectetur pariatur fatback tenderloin venison ex flank exercitation kevin occaecat.  Capicola in cillum, salami hamburger picanha sirloin sint aute aliqua doner porchetta deserunt fugiat.  Labore sirloin ut adipisicing occaecat, sausage do ea ad non picanha.
```




| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:courseid/submission/users/zip?only_last_try=:boolean |GET|_no parameter_| Returns / Download a zip file of all submission all users of a course. Only docent / tutor can access this.  `only_last_try` can be empty and defines whether all submissions or only the last should be downloaded| 


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:courseid/submission/users/:userid/zip?only_last_try=:boolean |GET|_no parameter_| Returns / Download a zip file of all submission all a special users (given by `userid`) of a course. Only docent / tutor or user itself can access this. `only_last_try` can be empty and defines whether all submissions or only the last should be downloaded.|

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:courseid/submissions/user/:userid/task/:taskid|GET|_no parameter_| Returns a detailed submission list of a student for one single task of one course. Only permitted for user himself, a docent of this course and admin / moderators.| 

*Answer*

````JavaScript
[
    {
        "submit_date": "2019-01-07 11:35:46",
        "exitcode": 0,
        "result": "fault: token and md5 hash are not identical\n",
        "submission_data": "01565468406540684065840",
        "passed": 0,
        "user_id": 76,
        "result_date": "2019-01-07 11:36:15",
        "filename": "Ohne Titel.txt",
        "submission_id": "241"
    }
]
````




| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses|GET|_no parameter_|Gives all Courses one is assigned to. One can see his subscription and his courses with edit privileges.| 

*Answer*

````JavaScript
[
    {
        "course_description": "another dummy entry",
        "course_tutor": [
            {
                "user_id": "53",
                "prename": "Max",
                "surname": "Supercrack",
                "email": "max@mni.thm.de"
            }
        ],
        "role_id": "4",
        "role_name": "docent",
        "course_name": "course no 42",
        "course_modul_id": "CSC123",
        "course_id": 4,
        "course_semester": "WS18/19",
        "course_docent": [
            {
                "user_id": "53",
                "prename": "John",
                "surname": "Hacker",
                "email": "john@mni.thm.de"
            },
            {
                "user_id": "54",
                "prename": "prof",
                "surname": "prof",
                "email": "prof@mni.thm.de"
            }
        ]
    }
] 
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id|GET|_no parameter_|course information and connected task, if user has subscription|

*Answer*

````JavaScript
{
    "course_description": "Compielerbau SS18",
    "creator": "1",
    "course_name": "Compilerbau",
    "tasks": [
        {
            "course_id": "2",
            "task_id": "3",
            "task_name": "NAME",
            "task_description": "Another desc"
        }
    ],
    "course_id": "2"
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/all|GET|_no parameter_|get all courses for searching purpose|

*Answer*

````JavaScript

[
    {
        "course_description": "another dummy entry",
        "course_tutor": [
            {
                "user_id": "53",
                "prename": "Max",
                "surname": "Supercrack",
                "email": "max@mni.thm.de"
            }
        ],
        "role_id": "4",
        "role_name": "docent",
        "course_name": "course no 42",
        "course_modul_id": "CS233",
        "course_id": 4,
        "course_semester": "SS19",
        "course_docent": [
            {
                "user_id": "53",
                "prename": "Sam",
                "surname": "Noname",
                "email": "sam@mni.thm.de"
            },
            {
                "user_id": "54",
                "prename": "prof",
                "surname": "prof",
                "email": "prof@mni.thm.de"
            }
        ]
    }
]

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/submissions|GET|_no parameter_|docents get all results of all users of all tasks|

*Answer:*

````JavaScript
[
    {
        "username": "test-user",
        "passed": 0,
        "surname": "Muster",
        "tasks": [
            {
                "A1": {
                    "task_name": "Aufgbe9",
                    "trials": 0,
                    "passed": false,
                    "passed_date": ""
                }
            },
            {
                "A2": {
                    "task_name": "Aufgbe8",
                    "trials": 0,
                    "passed": false,
                    "passed_date": ""
                }
            },
            {
                "A3": {
                    "task_name": "Aufgbe7",
                    "trials": 0,
                    "passed": false,
                    "passed_date": ""
                }
            },
            {
                "A4": {
                    "task_name": "Aufgbe4",
                    "trials": 1,
                    "passed": false,
                    "passed_date": ""
                }
            },
            {
                "A5": {
                    "task_name": "NAME",
                    "trials": 37,
                    "passed": false,
                    "passed_date": ""
                }
            }
        ],
        "prename": "Hans"
    },
    {
        "username": "blastudent",
        "passed": 0,
        "surname": "Muster",
        "tasks": [
            {
                "A1": {
                    "task_name": "Aufgbe9",
                    "trials": 0, /* He has not tried*/
                    "passed": false,
                    "passed_date": null
                }
            },
            {
                "A2": {
                    "task_name": "Aufgbe8",
                    "trials": 1,
                    "passed": true,
                    "passed_date": "2019-01-13 16:58:17"
                }
            },
            {
                "A3": {
                    "task_name": "Aufgbe7",
                    "trials": 34,
                    "passed": false,
                    "passed_date": null /* nothing passed yet*/
                }
            },
            {
                "A4": {
                    "task_name": "Aufgbe4",
                    "trials": 3,
                    "passed": true,
                    "passed_date": "2019-01-13 16:58:17"
                }
            },
            {
                "A5": {
                    "task_name": "NAME",
                    "trials": 50,
                    "passed": false,
                    "passed_date": null
                }
            }
        ],
        "prename": "Hans"
    },
    {
        "username": "bmnn57",
        "passed": 2,
        "surname": "",
        "tasks": [
            {
                "A1": {
                    "task_name": "Aufgbe9",
                    "trials": 1,
                    "passed": true,
                    "passed_date": "2019-01-13 16:58:17"
                }
            },
            {
                "A2": {
                    "task_name": "Aufgbe8",
                    "trials": 1,
                    "passed": true,
                    "passed_date": "2019-01-13 16:58:17"
                }
            },
            {
                "A3": {
                    "task_name": "Aufgbe7",
                    "trials": 3,
                    "passed": true,
                    "passed_date": "2019-01-13 16:58:17"
                }
            },
            {
                "A4": {
                    "task_name": "Aufgbe4",
                    "trials": 1,
                    "passed": true,
                    "passed_date": "2018-12-07 08:28:58"
                }
            },
            {
                "A5": {
                    "task_name": "NAME",
                    "trials": 19,
                    "passed": true,
                    "passed_date": "2018-11-12 09:58:59"
                }
            }
        ],
        "prename": "bmnn57"
    }
]

````



| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/submissions|GET|_no parameter_|User get all results of all courses of all tasks of all submissions as a matrix (#135)|


*Answer:*

````JavaScript
[
    {
        "course_description": "another dummy entry0",
        "course_name": "COURSE110",
        "tasks": [
            {
                "A1": {
                    "passed_date": "",
                    "task_name": "Task No 20181207_160048_UNITTEST",
                    "passed": false,
                    "deadline": "2018-12-02 01:00:00.0",
                    "trials": 2,
                    "task_id": "13"
                }
            },
            {
                "A2": {
                    "passed_date": "2019-01-07 22:04:11",
                    "task_name": "NAME",
                    "passed": true,
                    "deadline": "2018-12-02 01:00:00.0",
                    "trials": 4,
                    "task_id": "12"
                }
            }
        ],
        "course_modul_id": "CS10",
        "deadlines": [
            "2018-12-02 01:00:00.0",
            "2018-12-14 01:00:00.0",
        ],
        "course_id": "110",
        "course_semester": "WS14/15"
    }
]

````


*Old:*

````JavaScript

[
    {
        "course_description": "Compielerbau SS18",
        "submit_date": 1543407947000,
        "exitcode": 2,
        "result": "Error: Exitcode 2",
        "task_name": "NAME",
        "passed": 0,
        "result_date": 1543407947000,
        "course_name": "Compilerbau",
        "course_id": 2,
        "task_id": 3,
        "task_description": "Another desc",
        "submission_id": 53
    }
]

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/result|GET|_no parameter_|for a given task_id (`id`) the saved results get printed|

*Answer:*

````JavaScript

[
    {
        "submit_date": "2018-11-12 09:58:59",
        "exitcode": 2,
        "result": "correct: token and md5 hash are identical",
        "submission_data": "fkdjsfoadhsioöhdsi",
        "task_name": "NAME",
        "passed": "0",
        "user_id": "53",
        "result_date": 1543407947000,
        "filename": "myScript.sh",
        "course_id": "2",
        "task_id": "3",
        "submission_id": "39"
    }
]
````


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/info|GET|_no parameter_|for a given task_id (`id`) the information about test file acceptance is returned|

*Answer:*

````JavaScript
{
    "test_file_accept": false /*this can be null if NO test has been run yet*/, 
    "test_file_accept_error": "Dummy message",
    "testsystem_id": "secrettokenchecker",
    "task_name": "Aufgbe4",
    "deadline": 1549986878000,
    "test_file_name": "bash.sh",
    "course_id": "2",
    "task_id": 4,
    "task_description": "USW"
}
````


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/|GET|_no parameter_|get task details for a given task_id (`id`)|

*Answer:*

````JavaScript

{
    "testsystem_id": "secrettokenchecker",
    "task_name": "Aufgbe9",
    "test_type": "FILE",
    "course_id": "4",
    "task_id": "9",
    "task_description": "test"
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/submissions|GET|_no parameter_|as docent get all submissions for a task by all students|

*Answer:*

````JavaScript

[
    {
        "email": "",
        "username": "bmnn57",
        "exitcode": "0",
        "result": "correct: token and md5 hash are identical",
        "passed": "0",
        "surname": "",
        "user_id": "53",
        "prename": "bmnn57",
        "submission_id": "39"
    },
    {
        "email": "",
        "username": "bmnn57",
        "exitcode": "0",
        "result": "fault: token and md5 hash are not identical",
        "passed": "1",
        "surname": "",
        "user_id": "53",
        "prename": "bmnn57",
        "submission_id": "40"
    }
]

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/testsystems|GET|_no parameter_|Only Admin can access this information. TODO: Also docents|

*Answer:*

````JavaScript
[
    {
        "name": "Secretoken Checker",
        "testsystem_id": "java1",
        "description": "Sectretoken",
        "machine_port": "8000",
        "machine_ip": "000.000.000.000",
        "supported_formats": "BASH"
    }
]

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/testsystems/:id|GET|_no parameter_|Provides Testsystem details. Only Admin can access this information.|

*Answer:*

````JavaScript
{
    "name": "Secretoken Checker",
    "testsystem_id": "secrettokenchecker",
    "description": "Sectretoken",
    "machine_port": "8000",
    "machine_ip": "machine_ip",
    "supported_formats": "BASH"
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login|POST|username, password|Perform CAS Login, answers with true or false and sends a JWT in the Header. Also return if a user must accept the privacy policy, (look at example answer below) if he muss accept it, he get some "resend_data" information, just send the content of this resend to the "accept" route (will be specified below)|

````JavaScript
<html>
CAS Login
</html>

````

*Answer if NO policy must be accepted:*

````JavaScript
{
    "login_result": true,
    "show_privacy": false
}
````

*Answer IF a policy must be accepted:*

````JavaScript
{
    "login_result": true,
    "show_privacy": true,
    "resend_data": {
        "username": "bmnn57"
    }
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/users|POST|username, role_id, prename, surname, email|Create a guest user, only admin can do this|


*Call*

````JavaScript

{
	"role_id":16,
	"prename": "X",
	"surname": "Men",
	"password":"sicher",
	"email":"epost@thm.de",
	"username":"x-men"
}
````
*Answer:*

````JavaScript
{
    "success": true,
}
````


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/users/accept/privacy|POST|username|User will be created by accepting the policy and result if login was successfully. Also a Bearer Token is set inside the header|

*Call: (Hint, simply send everything from `resend_data` receiving from /api/v1/login*

````JavaScript
{
        "username": "bmnn57"
}
````

*Answer:*

````JavaScript
{
    "login_result": true,
    "show_privacy": false
}
````



| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/login/token|POST|name|Fake Login by name, sends back a valid token in Header and answer.|

*Answer:*

````JavaScript
/*Only for dev.*/

{
    "token": "eyJh..."
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses|POST|name, description, standard_task_typ, course_semester, course_modul_id, personalised_submission|Create a course, if user is `admin`.|

*Call*
````JavaScript
{
    "description": "another dummy entry",
    "name": "course no 42",
    "standard_task_typ": "SQL",
    "course_semester": "WS18/19",
    "course_modul_id": "CS2020",
    "personalised_submission": false
}

````

*Answer:*

````JavaScript
{
    "course_id": 81
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/subscribe|POST|_no parameter_|a student can subscribe a course|

*Answer:*

````JavaScript
{
    "success": false
}

````


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/unsubscribe|POST|_no parameter_|a student can unsubscribe a course|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/grant/tutor|POST|userid|a course docent can grand another user as tutor for this course|

*Answer:*

````JavaScript
{
    "success": true
}
````



| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/grant/docent|POST|userid|admin can grand docent rights to an user for this course|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/deny/docent|POST|userid|admin can revoke docent rights from an user for this course|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/deny/tutor|POST|userid|a course docent can revoke grands (deny) an existing tutor for this course|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/tasks|POST|name, description, test_type|docents can create a task for a course. Returns a 
upload URL which expects an Multipart File (field: `file` )|

*Call:*
````JavaScript
{
	"name": "Aufgabe 42",
	"description": "Dies ist eine dummy Beschreibung.",
	"test_type": "FILE",
	"testsystem_id": "sqlchecker",
	"deadline": "2018-12-24 23:59:59"
} 

````


*Answer:*

````JavaScript
{
    "success": true,
    "taskid": 113,
    "upload_url": "https://localhost:8080/api/v1/tasks/113/testfile/upload"
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/submit|POST|[data]|submit a solution for a given task_id (`id`). Returns a upload URL which expects an Multipart File (field: `file` ), if user send no data.|

**Method 1**

*Call*
````JavaScript
{"data":"2f2d45032dbe9c1b5e9cab6f6059df1d"}

````


*Answer:*

````JavaScript
{
    "success": "true",
    "taskid": "9",
    "submissionid": "250",
    "upload_url": "https://localhost:8080/file/upload"
}

````


**Method 2**

*Call*
````JavaScript
{}

````


*Answer:*

````JavaScript
{
    "success": "true",
    "taskid": "9",
    "submissionid": "251",
    "upload_url": "https://localhost:8080/api/v1/tasks/9/submissions/251/file/upload"
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/testsystems|POST|id, name, description, supported_formats, machine_port, machine_ip|Only Admin can create a testsystem. `id` means a unique testsystem short name.|

*Call:*

````JavaScript
{
	"id": "sql2checker",
	"name":"SQL Checker",
	"description": "Provide Test system for ...",
	"supported_formats": "SQL"
}

````

*Answer:*

````JavaScript
{
    "testsystem_id": "sql2checker"
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/users/grant/:userid |POST|userid|(Only) Admin can grant a registered user as a moderator, admin or revoke him to "normal user", which is student. Provide `role` in body as shown in example: |

*Call (revoke to student):*

````JavaScript
{
    "role": 16
}

*Call (grant to admin):*

````JavaScript
{
    "role": 1
}



*Call (grant to moderator):*

````JavaScript
{
    "role": 2
}



````

*Answer of a grant:*

````JavaScript
{
    "grant": "MODERATOR",
    "success": true
}

````

*Answer of a revoke:*

````JavaScript
{
    "revoke": "STUDENT",
    "success": true
}

````



| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id|PUT|name, description, standard_task_typ, course_semester, course_modul_id, personalised_submission|Update course information, you can also provide only one of these parameters.|


*Call:*

````JavaScript
{
    "description": "yet an updated entry",
    "name": "course no 8 nach Update",
    "standard_task_typ": "FILE",
    "course_semester": "WS18/19",
    "course_modul_id": "CS2020"
}

````


*Answer: `success` means if everything got changed.*

````JavaScript

{
    "success": true
}

````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/|PUT|name, description, filename, test_type, deadline, testsystem_id. These are optinal parameters, they can be empty. |update details for a task by task_id (`id`)|

*Call:*

````JavaScript
{
    "name": "NAME",
    "description": "Anotzher desc",
    "deadline": "2018-12-20 12:00:15",
    "test_type": "FILE"
}
````


*Answer:*

````JavaScript
{
    "success": true,
    "upload_url": "https://localhost:8080/api/v1/tasks/12/testfile/upload"
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/testsystems/:id|PUT|name, description, supported_formats, machine_port, machine_ip|Only Admin  can update this information. At least one of the parameter is required.|

*Call:*

````JavaScript
{
    "machine_port": 1234,
    "name": "a new very checker",
    "description": "XXXXX",
    "supported_formats": ".sql, "
}

````

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id|DELETE|_no parameter_|delete course, only if moderator or admin|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/tasks/:id/|DELETE|_no parameter_|remove a task by (`id`)|

*Answer:*

````JavaScript
{
    "success": true
}
````
| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/testsystems/:id|DELETE|_no parameter_|Only Admin can delete this information.|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/users/:userid|DELETE|_no parameter_|(Only) Admin can delete a registered user by its `username`.|

*Answer:*

````JavaScript
{
    "success": true
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/users/|DELETE|user_id_list|(Only) Admin can delete a list of registered user. `user_id_list` is a body parameter and a list containing userids.|

*Call:*

````JavaScript

{
    "user_id_list": [
        12,
        423,
        51,
        45
    ]
}
````

*Answer:*

````JavaScript
{
    "success": false
}
````

| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/users|GET| after=NULL or DATE, before=NULL or DATE, sort=NULL or asc or desc|Admin and docent and moderator can get all registered users. This parameters are URL Parameters. No parameter is required, a parameter works as a filter.|

*Call:*

````JavaScript
// example
https://localhost:8080/api/v1/users?before=2018-12-10&sort=desc
````


*Answer:*

````JavaScript
[
    {
        "email": "docent@mni.thm.de",
        "username": "docent",
        "surname": "Meier",
        "role_id": 8,
        "user_id": 58,
        "prename": "Hans",
        "last_login": 1543942149000
    },
    {
        "email": "test",
        "username": "hiwi",
        "surname": "super",
        "role_id": 16,
        "user_id": 2,
        "prename": "TEST",
        "last_login": 1543942146000
    }
]

````


| URL           | Method  |Parameters                                 | _Description_  
| ------------- |:-------:| ----------------------------------------- | ---------------|
| /api/v1/courses/:id/visibility|POST|userid|permitted user can set a visibility flagg for a course|

*Call*:
````JavaScript
{
    "typ": "HIDDEN"
}
````



*Answer:*

````JavaScript
{
    "success": true
}
````
