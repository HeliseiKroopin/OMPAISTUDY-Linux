var tokn = process.argv[2];
var data = [1, 47, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19];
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
