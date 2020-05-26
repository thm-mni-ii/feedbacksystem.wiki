**Get User**
----
  Returns json data about a single user.

* **URL**

  /api/v1/users/:userid

* **Method:**

  `GET`
  
*  **URL Params**

   **Required:**
 
   `userid=[integer]`

* **Data Params**

  None

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js
{
   "email":"simon.schniedenharn@mni.thm.de",
   "username":"ssnd94",
   "surname":"Schniedenharn",
   "role_id":1,
   "user_id":459,
   "role_name":"admin",
   "prename":"Simon"
}
```
 
* **Error Response:**

  * **Code:** 404 NOT FOUND <br />

  OR

  * **Code:** 401 UNAUTHORIZED <br />