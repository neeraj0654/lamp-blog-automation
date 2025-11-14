<?php
$host = '127.0.0.1';
$db = 'blog';
$user = 'bloguser';
$pass = 'blogpass';

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "SELECT id, title, content, created_at FROM posts ORDER BY created_at DESC";
$result = $conn->query($sql);

echo "<h2>All Posts</h2>";
echo "<a href='add.php'>Add New Post</a><hr>";

if ($result && $result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        echo "<h3>" . htmlspecialchars($row['title']) . "</h3>";
        echo "<p>" . nl2br(htmlspecialchars($row['content'])) . "</p>";
        echo "<small>Posted at " . $row['created_at'] . "</small><hr>";
    }
} else {
    echo "No posts found.";
}
?>


