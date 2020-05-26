**Get Course Users**
----
  Get all Users subscribed to a course

* **URL**

  /api/v1/courses/:courseid/users

* **Method:**

  `GET`
  
* **URL Params**
 
  courseid=[Number] courseid to get users from  

* **Data Params**

    None
    
* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
[
   {
      "username":"jodo93",
      "privacy_checked":true,
      "surname":"Doe",
      "role_id":4,
      "user_id":321,
      "prename":"John",
      "email":"John.Doe@mni.thm.de",
      "role":"docent"
   },
   {
      "username":"jodo93",
      "privacy_checked":true,
      "surname":"Doe",
      "role_id":4,
      "user_id":321,
      "prename":"John",
      "email":"John.Doe@mni.thm.de",
      "role":"docent"
   },
   ...
]
```
* **Error Response:**
  * **Code:** 401 UNAUTHORIZED <br />
  OR
  * **Code:** 500 BAD REQUEST <br />