**Delete Users**
----
  Delete multiple Users

* **URL**

  /api/v1/users

* **Method:**

  `DELETE`
  
*  **URL Params**
 
   None

* **Data Params**

   user_id_list=[Array<Number>] List of userids to be removed

* **Success Response:**

  * **Code:** 200 <br />
    **Content:** 
```js 
{
   "success":"true"
}
```
 
* **Error Response:**

  * **Code:** 401 UNAUTHORIZED <br />
          OR
  * **Code:** 500 BAD REQUEST <br />