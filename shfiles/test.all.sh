if [ "$1" -eq "1" ]; then
	curl -X POST "https://api.aistudy.uz/api/StudyAILms/Quiz/CheckQuizAndSaveResult" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer $tokn" \
  -d '{
    "quizId": 1,
    "quizQuestions": [
      {"quizQuestionId": 1, "answers": [{"answerId": 2, "state": true}]},
      {"quizQuestionId": 2, "answers": [{"answerId": 8, "state": true}]},
      {"quizQuestionId": 3, "answers": [{"answerId": 12, "state": true}]},
      {"quizQuestionId": 4, "answers": [{"answerId": 14, "state": true}]},
      {"quizQuestionId": 5, "answers": [{"answerId": 18, "state": true}]},
      {"quizQuestionId": 6, "answers": [{"answerId": 22, "state": true}]}
    ]
  }'
elif [ "$1" -eq "2" ]; then
	curl -v -X POST "https://api.aistudy.uz/api/StudyAILms/Quiz/CheckQuizAndSaveResult" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer $tokn" \
  -d '{
    "quizId": 2,
    "quizQuestions": [
      {"quizQuestionId": 7, "answers": [{"answerId": 26, "state": true}]},
      {"quizQuestionId": 8, "answers": [{"answerId": 29, "state": true}]},
      {"quizQuestionId": 9, "answers": [{"answerId": 34, "state": true}]},
      {"quizQuestionId": 10, "answers": [{"answerId": 37, "state": true}]},
      {"quizQuestionId": 11, "answers": [{"answerId": 41, "state": true}]},
      {"quizQuestionId": 12, "answers": [{"answerId": 48, "state": true}]}
    ]
  }'
elif [ "$1" -eq "3" ]; then
	curl -X POST "https://api.aistudy.uz/api/StudyAILms/Quiz/CheckQuizAndSaveResult" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer $tokn" \
  -d '{
    "quizId": 3,
    "quizQuestions": [
      {"quizQuestionId": 13, "answers": [{"answerId": 50, "state": true}]},
      {"quizQuestionId": 14, "answers": [{"answerId": 53, "state": true}]},
      {"quizQuestionId": 15, "answers": [{"answerId": 59, "state": true}]},
      {"quizQuestionId": 16, "answers": [{"answerId": 62, "state": true}]},
      {"quizQuestionId": 17, "answers": [{"answerId": 68, "state": true}]},
      {"quizQuestionId": 18, "answers": [{"answerId": 70, "state": true}]},
      {"quizQuestionId": 19, "answers": [{"answerId": 75, "state": true}]}
    ]
  }'
elif [ "$1" -eq "4" ]; then
	curl -X POST "https://api.aistudy.uz/api/StudyAILms/Quiz/CheckQuizAndSaveResult" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer $tokn" \
  -d '{
    "quizId": 4,
    "quizQuestions": [
      {"quizQuestionId": 20, "answers": [{"answerId": 77, "state": true}]},
      {"quizQuestionId": 21, "answers": [{"answerId": 82, "state": true}]},
      {"quizQuestionId": 22, "answers": [{"answerId": 86, "state": true}]},
      {"quizQuestionId": 23, "answers": [{"answerId": 90, "state": true}]},
      {"quizQuestionId": 24, "answers": [{"answerId": 95, "state": true}]},
      {"quizQuestionId": 25, "answers": [{"answerId": 100, "state": true}]},
      {"quizQuestionId": 26, "answers": [{"answerId": 101, "state": true}]}
    ]
  }'
elif [ "$1" -eq "5" ]; then
	curl -X POST "https://api.aistudy.uz/api/StudyAILms/Quiz/CheckQuizAndSaveResult" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -H "Authorization: Bearer $tokn" \
  -d '{
    "quizId": 5,
    "quizQuestions": [
      {"quizQuestionId": 27, "answers": [{"answerId": 106, "state": true}]},
      {"quizQuestionId": 28, "answers": [{"answerId": 112, "state": true}]},
      {"quizQuestionId": 29, "answers": [{"answerId": 114, "state": true}]},
      {"quizQuestionId": 30, "answers": [{"answerId": 117, "state": true}]},
      {"quizQuestionId": 31, "answers": [{"answerId": 122, "state": true}]},
      {"quizQuestionId": 32, "answers": [{"answerId": 127, "state": true}]},
      {"quizQuestionId": 33, "answers": [{"answerId": 130, "state": true}]},
      {"quizQuestionId": 34, "answers": [{"answerId": 135, "state": true}]},
      {"quizQuestionId": 35, "answers": [{"answerId": 139, "state": true}]},
      {"quizQuestionId": 36, "answers": [{"answerId": 142, "state": true}]},
      {"quizQuestionId": 37, "answers": [{"answerId": 146, "state": true}]},
      {"quizQuestionId": 38, "answers": [{"answerId": 149, "state": true}]}
    ]
  }'
else
	echo "topilmadi!"
fi