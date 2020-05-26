**Post Course**
----
  Creates a new Course

* **URL**

  /api/v1/courses/

* **Method:**

  `POST`
  
* **URL Params**
 
  None  

* **Data Params**

  name = [String] Name of the Course  
  description = [String] Description of the Course  
  standard_task_typ = [String] standard_task_typ of the Course  
  course_semester = [String] Semester of the Course  
  course_modul_id = [String] Modul Id of the Course  
  course_end_date = [String] Date after wich the course is considered ended 
  personalised_submission = [String] ???

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
{
   "0":{
      "course_description":"###### Eine Beschreibung\n\n`Web P2 Testprojekt`",
      "course_tutor":[
         {
            "user_id":"3",
            "prename":"John",
            "surname":"Doe",
            "email":"John@Doe.de"
         }
      ],
      "role_id":1,
      "role_name":"Admin",
      "course_name":"Web P 2",
      "course_modul_id":"",
      "course_id":129,
      "course_semester":"",
      "course_docent":[
         {
            "user_id":"414",
            "prename":"John",
            "surname":"Doe",
            "email":"John.Doe@mni.thm.de"
         },
         {
            "user_id":"513",
            "prename":"Johnanne",
            "surname":"Doe",
            "email":"Johnanne.Doe@mni.thm.de"
         }
      ],
      "personalised_submission":"0",
      "course_end_date":null
   }
}
```
* **Error Response:**
  * **Code:** 401 UNAUTHORIZED <br />
  OR
  * **Code:** 500 BAD REQUEST <br />