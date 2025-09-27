<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Survey Results</title>
    <link rel="stylesheet" type="text/css" href="survey.css">
</head>
<body>
    <div class="thanks-box">
        <h1>Thank you, ${user.firstName}!</h1>
        <p>We appreciate your time for completing this survey. Here’s the information you provided:</p>
        <hr>

        <h2>Your Information</h2>
        <p><label>Email:</label> ${user.email}</p>
        <p><label>First Name:</label> ${user.firstName}</p>
        <p><label>Last Name:</label> ${user.lastName}</p>
        <p><label>Date of Birth:</label> ${user.dateOfBirth}</p>

        <h2>Survey Details</h2>
        <p><label>Heard From:</label> ${user.heardFrom}</p>
        <p>
            <label>Wants Updates:</label> 
            <span class="${user.wantsUpdates ? 'yes' : 'no'}">
              ${user.wantsUpdates ? "YES, I'd like that." : "No"}
            </span>
         </p>

         <p>
           <label>Email OK:</label> 
           <span class="${user.emailOK ? 'yes' : 'no'}">
              ${user.emailOK ? "YES, please send me email announcements." : "No"}
           </span>
         </p>
        
        <p><label>Preferred Contact:</label> ${user.contactVia}</p>

        <hr>
        <p class="final">We’ll keep in touch soon!</p>

        <div style="margin-top: 20px;">
            <form action="survey" method="get">
                <input type="hidden" name="action" value="join">
                <button type="submit" class="return-btn">Return</button>
            </form>
        </div>
    </div>
</body>
</html>
