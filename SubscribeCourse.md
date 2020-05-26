**Subscribe Course**
----
  Subscribe to a course

* **URL**

  /api/v1/courses/:id/subscribe

* **Method:**

  `POST`
  
* **URL Params**
 
  id=[Number] courseid to subscribe to  

* **Data Params**
 
  None
 
* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
{
  "course_id": 4,
  "success": true
}
```
* **Error Response:**
  * **Code:** 401 UNAUTHORIZED <br />
  OR
  * **Code:** 500 BAD REQUEST <br />