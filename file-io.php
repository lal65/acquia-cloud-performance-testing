<?php

$start_time = microtime(true);

// Perform a disk write operation
$file = '/mnt/gfs/' . get_current_user() . '/tmp/test_file.txt';
file_put_contents($file, 'This is a test.');
$write_time = microtime(true);

// Perform a disk read operation
$content = file_get_contents($file);
$read_time = microtime(true);

$total_write = ($write_time - $start_time);
$total_read = ($read_time - $write_time);

echo "Write time: " . $total_write . " seconds\n";
echo "Read time: " . $total_read . " seconds\n";

unlink($file); // Clean up
