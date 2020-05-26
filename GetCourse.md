**Get Course**
----
  Returns json object with a specific Courses data.

* **URL**

  /api/v1/courses/:id

* **Method:**

  `GET`
  
*  **URL Params**
 
   id = [Number] Courseid 

* **Data Params**

  None   

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
{
   "JSON":{
      "course_description":"DEMO KURS",
      "course_tutor":[
         {
            "user_id":"737",
            "prename":"demotutor",
            "surname":"demotutor",
            "email":"demotutor@demotutor.de"
         }
      ],
      "creator":1,
      "role_name":"admin",
      "course_name":"DEMO KURS",
      "tasks":[
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":248,
            "evaluation":[
               {
                  "testsystem_id":"secrettokenchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               }
            ],
            "task_description":"A11",
            "submission_data":null,
            "task_name":"A11",
            "testsystems":[
               {
                  "name":"Secretoken Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"secrettokenchecker",
                  "description":"Sectretoken",
                  "machine_port":"8000",
                  "machine_ip":"000.000.000.000",
                  "supported_formats":"BASH",
                  "test_file_name":"scriptfile,testfile",
                  "task_id":248,
                  "accepted_input":3,
                  "ordnr":1
               }
            ],
            "deadline":1590951600000,
            "file":null,
            "load_external_description":false,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":254,
            "evaluation":[
               {
                  "testsystem_id":"secrettokenchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               }
            ],
            "task_description":"MD5 mit Aufgabenstellung",
            "submission_data":null,
            "task_name":"MD5 mit Aufgabenstellung",
            "testsystems":[
               {
                  "name":"Secretoken Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"secrettokenchecker",
                  "description":"Sectretoken",
                  "machine_port":"8000",
                  "machine_ip":"000.000.000.000",
                  "supported_formats":"BASH",
                  "test_file_name":"scriptfile",
                  "task_id":254,
                  "accepted_input":3,
                  "ordnr":1
               }
            ],
            "deadline":1582953579000,
            "file":null,
            "load_external_description":true,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":263,
            "evaluation":[
               {
                  "testsystem_id":"gitchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               },
               {
                  "testsystem_id":"nodechecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":2,
                  "submission_id":0
               },
               {
                  "testsystem_id":"plagiarismchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":3,
                  "submission_id":0
               }
            ],
            "task_description":"Git + Node ",
            "submission_data":null,
            "task_name":"Git + Node ",
            "testsystems":[
               {
                  "name":"gitchecker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"gitchecker",
                  "description":"null",
                  "machine_port":null,
                  "machine_ip":"null",
                  "supported_formats":"null",
                  "test_file_name":"structurecheck",
                  "task_id":263,
                  "accepted_input":1,
                  "ordnr":1
               },
               {
                  "name":"Node Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"nodechecker",
                  "description":"Provides Node Docker with Pupeteer for Testing JavaScript",
                  "machine_port":null,
                  "machine_ip":null,
                  "supported_formats":null,
                  "test_file_name":"nodetest.zip",
                  "task_id":263,
                  "accepted_input":2,
                  "ordnr":2
               },
               {
                  "name":"plagiarismchecker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"plagiarismchecker",
                  "description":null,
                  "machine_port":null,
                  "machine_ip":null,
                  "supported_formats":null,
                  "test_file_name":"config.json",
                  "task_id":263,
                  "accepted_input":0,
                  "ordnr":3
               }
            ],
            "deadline":1585680003000,
            "file":null,
            "load_external_description":false,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":283,
            "evaluation":[
               {
                  "testsystem_id":"multiplechoicechecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               }
            ],
            "task_description":"###### Demoaufgabe ",
            "submission_data":null,
            "task_name":"Multiple Choice Demo",
            "testsystems":[
               {
                  "name":" Multiple Choice Checker ",
                  "test_file_accept":null,
                  "test_file_accept_error":null,
                  "testsystem_id":"multiplechoicechecker",
                  "description":"",
                  "machine_port":"0",
                  "machine_ip":"",
                  "supported_formats":"",
                  "test_file_name":"exercise.csv",
                  "task_id":283,
                  "accepted_input":4,
                  "ordnr":1
               }
            ],
            "deadline":1582977892000,
            "file":null,
            "load_external_description":true,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":284,
            "evaluation":[
               {
                  "testsystem_id":"nodechecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               }
            ],
            "task_description":"Neuer Test mit TMP Pathes",
            "submission_data":null,
            "task_name":"Neuer Test mit TMP Pathes",
            "testsystems":[
               {
                  "name":"Node Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"nodechecker",
                  "description":"Provides Node Docker with Pupeteer for Testing JavaScript",
                  "machine_port":null,
                  "machine_ip":null,
                  "supported_formats":null,
                  "test_file_name":"nodetest.zip",
                  "task_id":284,
                  "accepted_input":2,
                  "ordnr":1
               }
            ],
            "deadline":1582992953000,
            "file":null,
            "load_external_description":false,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":285,
            "evaluation":[
               {
                  "testsystem_id":"secrettokenchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               }
            ],
            "task_description":"Compiler Regex",
            "submission_data":null,
            "task_name":"Compiler Regex",
            "testsystems":[
               {
                  "name":"Secretoken Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"secrettokenchecker",
                  "description":"Sectretoken",
                  "machine_port":"8000",
                  "machine_ip":"000.000.000.000",
                  "supported_formats":"BASH",
                  "test_file_name":"scriptfile,testfile",
                  "task_id":285,
                  "accepted_input":3,
                  "ordnr":1
               }
            ],
            "deadline":1582993086000,
            "file":null,
            "load_external_description":false,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":286,
            "evaluation":[
               {
                  "testsystem_id":"sqlchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               }
            ],
            "task_description":"# SQL TEST <a href=\"#\">a</a>\n* title\n** test",
            "submission_data":null,
            "task_name":"SQL",
            "testsystems":[
               {
                  "name":"SQL Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"sqlchecker",
                  "description":"XXXXX",
                  "machine_port":"1234",
                  "machine_ip":"000.000.000.000",
                  "supported_formats":".sql, ",
                  "test_file_name":"sections.json,db.sql",
                  "task_id":286,
                  "accepted_input":3,
                  "ordnr":1
               }
            ],
            "deadline":1582970928000,
            "file":null,
            "load_external_description":false,
            "course_id":"136"
         },
         {
            "submit_date":null,
            "combined_passed":null,
            "external_description":null,
            "task_id":287,
            "evaluation":[
               {
                  "testsystem_id":"secrettokenchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":1,
                  "submission_id":0
               },
               {
                  "testsystem_id":"plagiarismchecker",
                  "exitcode":0,
                  "result":null,
                  "passed":null,
                  "result_date":null,
                  "ordnr":2,
                  "submission_id":0
               }
            ],
            "task_description":"Secrettoken + Plagiat",
            "submission_data":null,
            "task_name":"Secrettoken + Plagiat",
            "testsystems":[
               {
                  "name":"Secretoken Checker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"secrettokenchecker",
                  "description":"Sectretoken",
                  "machine_port":"8000",
                  "machine_ip":"000.000.000.000",
                  "supported_formats":"BASH",
                  "test_file_name":"scriptfile",
                  "task_id":287,
                  "accepted_input":3,
                  "ordnr":1
               },
               {
                  "name":"plagiarismchecker",
                  "test_file_accept":true,
                  "test_file_accept_error":"",
                  "testsystem_id":"plagiarismchecker",
                  "description":null,
                  "machine_port":null,
                  "machine_ip":null,
                  "supported_formats":null,
                  "test_file_name":"config.json",
                  "task_id":287,
                  "accepted_input":0,
                  "ordnr":2
               }
            ],
            "deadline":1583007736000,
            "file":null,
            "load_external_description":false,
            "course_id":"136"
         }
      ],
      "course_modul_id":"",
      "course_id":136,
      "course_docent":[
         {
            "user_id":"324",
            "prename":"John",
            "surname":"Doe",
            "email":"John.Doe@mni.thm.de"
         }
      ],
      "personalised_submission":false,
      "course_end_date":null,
      "role_id":1,
      "plagiarism_script":false,
      "standard_task_typ":"secrettokenchecker",
      "course_semester":"null"
   }
}
```
 
* **Error Response:**

  * **Code:** 500 BAD REQUEST <br />

  OR

  * **Code:** 401 UNAUTHORIZED <br />