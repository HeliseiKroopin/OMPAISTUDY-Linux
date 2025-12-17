node ./js/index4.js $tokn
bash "$(dirname "$0")/test.all.sh" 4
bash "$(dirname "$0")/test.all.sh" 5
curl -X POST "https://api.aistudy.uz/api/StudyAILms/Progress/StartCourseProgress?courseId=4" \
  -H "Accept: application/json, text/plain, */*" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $tokn" \
  -H "Origin: https://omp.aistudy.uz" \
  -H "Referer: https://omp.aistudy.uz/" \
  -H "User-Agent: Mozilla/5.0 (X11; Linux x86_64) Chrome/143.0.0.0" \
  --data '{}'
