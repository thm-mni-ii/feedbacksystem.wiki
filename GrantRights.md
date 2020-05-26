**Grant Rights**
----
  Change a Users global rights

* **URL**

  /api/v1/users/grant/:userid

* **Method:**

  `POST`
  
*  **URL Params**
 
   userid=[Number]

* **Data Params**
  
   role=[String| Student/Moderator/Admin]

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
{
   "grant":<role>,
   "success":"true"
}
```
 
* **Error Response:**

  * **Code:** 500 BAD REQUEST <br />

  OR

  * **Code:** 401 UNAUTHORIZED <br />