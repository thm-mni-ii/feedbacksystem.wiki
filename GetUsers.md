**Get Users**
----
  Returns json array with every Users data.

* **URL**

  /api/v1/users/

* **Method:**

  `GET`
  
*  **URL Params**
 
   None

* **Data Params**

  before = [String | must be parsable by DateParser] Only list users with last Login before value   
  after = [String | must be parsable by DateParser] Only list users with last Login after value  
  sort = [String| desc/asc] Sort list before returning  
  showDeleted = [Boolean]  

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
[{
   "email":"xxx.xxx@mni.thm.de",
   "username":"xxx",
   "surname":"xxx",
   "role_id":1,
   "user_id":459,
   "role_name":"admin",
   "prename":"xxx"
},
{...}]
```
 
* **Error Response:**

  * **Code:** 500 BAD REQUEST <br />

  OR

  * **Code:** 401 UNAUTHORIZED <br />