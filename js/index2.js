var tokn = process.argv[2]
var data = [19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30];
//var tokn="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJodHRwOi8vc2NoZW1hcy54bWxzb2FwLm9yZy93cy8yMDA1LzA1L2lkZW50aXR5L2NsYWltcy9uYW1lIjoiQkFMTE8xIiwianRpIjoiYThiYTcxYmUtODYzMC00Y2U3LTkyZWYtOGRjYmZkYzNlYjIwIiwiSWQiOiI5MGYxNmMxMy1mMmM5LTQ3NjUtZGM5NC0wOGRlM2I3ZWIwMDciLCJGdWxsTmFtZSI6Ik1PSElOVVIgTVVYVEFSSk9OT1ZBIE1BUlVGIFFJWkkiLCJNYWluUm9sZUlkIjoiIiwiUmVnaW9uSWQiOiIxNSIsIkFsbFJvbGVzIjoiU3R1ZGVudCIsImh0dHA6Ly9zY2hlbWFzLm1pY3Jvc29mdC5jb20vd3MvMjAwOC8wNi9pZGVudGl0eS9jbGFpbXMvcm9sZSI6IlN0dWRlbnQiLCJleHAiOjE3NjU4Njc5OTQsImlzcyI6Imh0dHA6Ly9sb2NhbGhvc3Q6NDQzNjQiLCJhdWQiOiJodHRwOi8vbG9jYWxob3N0OjQyMDAifQ.33JcSpubjdIiSU9QLRoxgbJ9QqXAVa3zrFhrHOJ_hWQ";
for(var i = 0; i < 20;i++) {
	fetch("https://api.aistudy.uz/api/StudyAILms/UserWatchStory/CreateOrUpdateLessonWatch", {
	  method: "POST",
	  headers: {
	    "Accept": "application/json, text/plain, */*",
	    "Content-Type": "application/json",
	    "Authorization": "Bearer " + tokn, // tokn oldindan e’lon qilingan bo‘lsin
	    "Origin": "https://omp.aistudy.uz",
	    "Referer": "https://omp.aistudy.uz/",
	  },
	  body: JSON.stringify({
	    lessonId: data[i],
	    language: "uz",
	    percentJson: {
	      uz: "100.00",
	      ru: "100.00",
	      en: "100.00"
	    },
	    usedTime: 1000.962666
	  })
	})
	.then(r => r.json())
	.then(d => console.log(d))
	.catch(e => console.error(e));
	
}
