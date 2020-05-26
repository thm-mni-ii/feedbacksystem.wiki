**Post User**
----
  Create a new User

* **URL**

  /api/v1/users/

* **Method:**

  `POST`
  
*  **URL Params**
 
   None

* **Data Params**

  roleid = [Number]   
  prename = [String]
  surname = [String]
  password = [String]
  email = [String| valid Email]
  username = [String]

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
{
   "email":"xxx.xxx@xxx.xx",
   "username":"xxx",
   "surname":"xxx",
   "role_id":xxx,
   "user_id":xxx,
   "role_name":"xxx",
   "prename":"xxx"
}
```
 
* **Error Response:**

  * **Code:** 500 BAD REQUEST <br />

  OR

  * **Code:** 401 UNAUTHORIZED <br />