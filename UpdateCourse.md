**Update Course**
----
  Updates a Course

* **URL**

  /api/v1/courses/:id

* **Method:**

  `PUT`
  
* **URL Params**
 
  id=[Number] courseid to update  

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
  "success": true
}
```
* **Error Response:**
  * **Code:** 401 UNAUTHORIZED <br />
  OR
  * **Code:** 500 BAD REQUEST <br />