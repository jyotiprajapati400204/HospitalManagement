<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Login</title>

        <style>
            body {
                font-family: Arial, sans-serif;
                background: linear-gradient(to right, #e3f2fd, #fce4ec);
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }

            .login-box {
                background: white;
                padding: 30px;
                width: 300px;
                border-radius: 15px;
                border: 2px solid black;


                box-shadow: 0 10px 25px rgba(102, 126, 234, 0.5);

                text-align: center;
            }

            h2 {
                margin-bottom: 20px;
                color: #333;
            }

            input {
                width: 90%;
                padding: 10px;
                margin: 10px 0;
                border: 1px solid #ccc;
                border-radius: 6px;
                outline: black;
            }

            input:focus {
                border-color: #667eea;
                box-shadow: 0 0 5px rgba(102,126,234,0.5);
            }

            button {
                width: 100%;
                padding: 10px;
                margin-top: 10px;
                background-color: #667eea;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                transition: 0.3s;
            }

            button:hover {
                background-color: #5a67d8;
                box-shadow: 0 5px 15px rgba(102,126,234,0.4);
            }

            .login-box:hover {
                transform: scale(1.02);
                transition: 0.3s;
            }
        </style>
    </head>

    <body>

        <div class="login-box">
            <h2>Login</h2>

            <form method="post" action="/login">

                <input type="text" name="username" placeholder="Username"/>
                <br><br>

                <input type="password" name="password" placeholder="Password"/>
                <br><br>
                <button>Login</button>
<!--                <button>Reset</button>
                 <button>Update</button>-->
            </form>
<!--             <div class="alert alert-danger" th:if="${param.error}">
                    Invalid username or password
                </div>-->
        </div>

    </body>
</html>
