<?php
$host = '127.0.0.1';
$db = 'blog';
$user = 'bloguser';
$pass = 'blogpass';

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $title = $conn->real_escape_string($_POST['title']);
    $content = $conn->real_escape_string($_POST['content']);

    $sql = "INSERT INTO posts (title, content) VALUES ('$title', '$content')";
    $conn->query($sql);

    header("Location: view.php");
    exit;
}
?>

<h2>Add Post</h2>

<form method="post">
  Title: <input name="title" required><br><br>
  Content:<br>
  <textarea name="content" rows="6" cols="50" required></textarea><br><br>
  <button type="submit">Submit</button>
</form>

