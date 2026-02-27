let history=[];
let lucky=0;
let total=0;
let interval;

function generateRandom(){
    const output=document.getElementById("output");
    clearInterval(interval);

    let final=Math.floor(Math.random()*1000);
    let count=0;

    interval=setInterval(()=>{
        output.innerText=Math.floor(Math.random()*1000).toString().padStart(3,"0");
        count++;

        if(count>20){
            clearInterval(interval);
            output.innerText=final.toString().padStart(3,"0");
            total++;

            if(final===777){
                output.classList.add("lucky");
                lucky++;
            }else output.classList.remove("lucky");

            updateHistory(final);
            saveScore();
            updateStats();
            aiPrediction(final);
        }
    },document.getElementById("speed").value);
}

function resetNumber(){
    document.getElementById("output").innerText="000";
}

function updateHistory(num){
    history.unshift(num);
    if(history.length>5) history.pop();
    document.getElementById("history").innerHTML=
        history.map(n=>`<li>${n}</li>`).join("");
}

function updateStats(){
    document.getElementById("stats").innerText=
        `Rolls: ${total} | Lucky(777): ${lucky}`;
}

function aiPrediction(num){
    document.getElementById("prediction").innerText =
        num===777 ? "🎯 JACKPOT! AI predicts big luck!" : "🤖 AI says keep trying";
}

function saveScore(){
    if(!window.user) return;
    db.collection("leaderboard").doc(user.uid).set({
        name:user.displayName,
        lucky:lucky
    });
}

function loadLeaderboard(){
    db.collection("leaderboard")
      .orderBy("lucky","desc")
      .limit(5)
      .onSnapshot(snap=>{
        document.getElementById("leaderboard").innerHTML=
          snap.docs.map(d=>`<li>${d.data().name} - ${d.data().lucky}</li>`).join("");
      });
}
