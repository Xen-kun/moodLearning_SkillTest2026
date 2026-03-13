function getCurrentTime() {
    fetch("time.php")
        .then(response => response.json())
        .then(data => {

            const datetime = new Date(data.datetime);
            const time = datetime.toLocaleTimeString();

            document.getElementById("timeDisplay").innerText = time;
        })
        .catch(error => console.log(error));
}

setInterval(getCurrentTime, 1000);
getCurrentTime();