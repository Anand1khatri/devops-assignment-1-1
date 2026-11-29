CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)

if [ "$CODE" -eq 200 ]; then
    echo "OK"
    exit 0
else
    echo "FAIL ($CODE)"
    exit 1
fi
