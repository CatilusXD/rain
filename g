<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Rain Image with Link</title>

<style>
html, body {
    margin: 0;
    padding: 0;
    width: 100%;
    height: 100%;
    background: black;
    overflow: hidden;
}

/* Image container */
.image-container {
    position: relative;
    width: 100%;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    z-index: 1;
}

/* Image */
.image-container img {
    max-width: 100%;
    max-height: 100%;
}

/* Rain layer */
.rain-layer {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    pointer-events: none; /* clicks pass through */
    z-index: 2;
}

/* Rain drops */
.rain {
    position: absolute;
    top: -30px;
    width: 2px;
    height: 25px;
    background: white;
    opacity: 0.8;
    animation: fall linear infinite;
}

@keyframes fall {
    to {
        transform: translateY(110vh);
    }
}

/* Bottom link text */
.footer-link {
    position: fixed;
    bottom: 15px;
    width: 100%;
    text-align: center;
    z-index: 3;
}

.footer-link a {
    color: white;
    text-decoration: none;
    font-size: 18px;
}

.footer-link a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="image-container">
    <img src="file:///C:/Users/24CHolland/OneDrive%20-%20Amersham%20School/Pictures/New%20Project.png">
</div>

<!-- Rain container -->
<div class="rain-layer" id="rainLayer"></div>

<!-- Bottom link -->
<div class="footer-link">
    <a href="#"><strong><em>click to view callums work</em></strong></a>
</div>

<script>
const rainLayer = document.getElementById("rainLayer");

function createRain() {
    const drop = document.createElement("div");
    drop.className = "rain";
    drop.style.left = Math.random() * window.innerWidth + "px";
    drop.style.animationDuration = (Math.random() * 1 + 0.6) + "s";
    drop.style.opacity = Math.random();

    rainLayer.appendChild(drop);

    setTimeout(() => {
        drop.remove();
    }, 2000);
}

setInterval(createRain, 40);
</script>

</body>
</html>
