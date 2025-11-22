<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Will You Marry Me?</title>

<!-- Google font -->
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;700&display=swap" rel="stylesheet">

<style>
    body {
        margin: 0;
        font-family: "Playfair Display", serif;
        background: #000;
        color: white;
        overflow-x: hidden;
        scroll-behavior: smooth;
    }

    /* SECTION 1 – Romantic intro */
    .hero {
        min-height: 120vh;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        text-align: center;
        padding: 20px;
        background: url('https://i.imgur.com/TwqKk6J.png') repeat; /* hearts background */
        background-size: 150px;
        position: relative;
    }

    .hero::after {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.4);
    }

    .hero h1 {
        font-size: 3rem;
        max-width: 900px;
        position: relative;
        z-index: 1;
        animation: fadeIn 3s ease-out forwards;
        margin-bottom: 20px;
    }

    .love-paragraph {
        font-size: 1.5rem;
        max-width: 800px;
        color: #ffdae9;
        text-shadow: 1px 1px 8px #ff69b4;
        position: relative;
        z-index: 1;
        line-height: 2rem;
        animation: fadeIn 4s ease-out forwards;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    /* SECTION 2 – Ring section */
    .ring-section {
        min-height: 140vh;
        background: linear-gradient(to bottom, #0a0a0a, #1a1a1a);
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 40px;
        text-align: center;
    }

    .ring-container {
        width: 250px;
        height: 250px;
        position: relative;
        margin-bottom: 30px;
        filter: drop-shadow(0 0 25px gold);
        animation: appearRing 2s ease-out forwards;
        opacity: 0;
    }

    .ring-real {
        width: 250px;
        height: 250px;
        border: 12px solid gold;
        border-radius: 50%;
        background: radial-gradient(circle at 30% 30%, #fff4d0 0%, #d4b44c 40%, #a88a2c 70%, #6e590f 100%);
        animation: rotate 8s linear infinite;
        margin: auto;
        position: relative;
    }

    .gem {
        width: 120px;
        height: 120px;
        background: linear-gradient(135deg, #d9f9ff, #8fdfff, #c8f1ff);
        clip-path: polygon(50% 0%, 90% 35%, 75% 100%, 25% 100%, 10% 35%);
        position: absolute;
        top: -60px;
        left: 50%;
        transform: translateX(-50%);
        filter: drop-shadow(0 0 25px #b2f1ff);
    }

    @keyframes rotate {
        from { transform: rotate(0deg);}
        to { transform: rotate(360deg);}
    }

    @keyframes appearRing {
        from {opacity:0; transform: scale(0.5);}
        to {opacity:1; transform: scale(1);}
    }

    h2 {
        font-size: 2.5rem;
        margin-top: 30px;
        animation: fadeIn 3s ease-out forwards;
    }

    .yes-btn {
        margin-top: 40px;
        padding: 18px 40px;
        background: gold;
        border: none;
        font-size: 1.5rem;
        border-radius: 50px;
        cursor: pointer;
        color: #3a3000;
        box-shadow: 0 0 25px gold;
        transition: 0.3s;
    }
    .yes-btn:hover {
        transform: scale(1.1);
        box-shadow: 0 0 35px gold;
    }

    .firework {
        position: fixed;
        width: 10px; height: 10px;
        border-radius: 50%;
        pointer-events: none;
        animation: explode 1s ease-out forwards;
    }

    @keyframes explode {
        0% { transform: scale(1); opacity: 1; }
        100% { transform: scale(20); opacity: 0; }
    }

    audio {
        display: none;
    }
</style>
</head>
<body>

<!-- Background music -->
<audio autoplay loop>
    <source src="https://cdn.pixabay.com/audio/2023/03/01/audio_63db4dedf1.mp3" type="audio/mp3">
</audio>

<!-- Section 1 – Love Letter -->
<div class="hero">
    <h1>Since the day I met you, I always loved you.</h1>
    <p class="love-paragraph">
        From the very first moment our paths crossed, I knew that my life had changed forever. 
        Every smile, every laugh, every quiet glance shared between us has filled my heart with a joy 
        I never thought possible. You have become my inspiration, my safe haven, and the dream I 
        never want to wake from. I imagine our future together—every sunrise, every adventure, 
        every challenge, and every quiet evening we will share—knowing that each moment with you 
        is a treasure beyond measure. You are my heart, my soul, my everything, and today I want 
        to ask you a question that has been in my heart from the very start...
    </p>
</div>

<!-- Section 2 – Ring and YES button -->
<div class="ring-section">
    <div class="ring-container">
        <div class="ring-real">
            <div class="gem"></div>
        </div>
    </div>

    <h2>Will you marry me, Ella?</h2>
    <button class="yes-btn" onclick="celebrate()">YES! 💍</button>
</div>

<script>
function celebrate() {
    for (let i = 0; i < 20; i++) {
        let fw = document.createElement("div");
        fw.classList.add("firework");
        fw.style.left = Math.random() * window.innerWidth + "px";
        fw.style.top = Math.random() * window.innerHeight + "px";
        fw.style.background = `hsl(${Math.random()*360}, 100%, 70%)`;
        document.body.appendChild(fw);
        setTimeout(() => { fw.remove(); }, 1000);
    }
    alert("Yayyyyyyy, you're my wife!!! 💛✨");
}
</script>

</body>
</html>
