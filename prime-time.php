<?php
// This is a very naive, quick and dirty CPU test that finds as many prime
// numbers as possible in 5-ish seconds.  Each sequential prime gets more
// expensive to calculate.

$start = microtime(true);

$targetDuration = 5.0;

function isPrime($n) {
    if ($n < 2) return false;
    for ($i = 2; $i <= sqrt($n); $i++) {
        if ($n % $i == 0) return false;
    }
    return true;
}

$primeCount = 0;
$num = 2;

while ((microtime(true) - $start) < $targetDuration) {
    if (isPrime($num)) {
        $primeCount++;
    }
    $num++;
}

$end = microtime(true);
$duration = $end - $start;

echo "Completed in {$duration} seconds.\n";
echo "Primes found: {$primeCount}\n";
