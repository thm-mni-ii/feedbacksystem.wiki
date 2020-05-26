**Get Courses**
----
  Returns json array with every Courses data.

* **URL**

  /api/v1/courses/

* **Method:**

  `GET`
  
* **URL Params**
 
  hiddenCourses=[Boolean] Decides wether courses flagged as hidden should be displayed  

 
* **Data Params**

  None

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