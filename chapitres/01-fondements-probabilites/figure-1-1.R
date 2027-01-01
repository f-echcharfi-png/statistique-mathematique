# Figure 1.1 — De l'expérience aléatoire à l'événement
# Statistique mathématique — Farid ECHCHARFI
# R >= 4.0 ; aucun package nécessaire.
# Depuis le dossier du chapitre : Rscript figures/figure-1-1.R
# Les données sont construites en R, les interactions en JavaScript.

omega <- 1:6
evenements <- list(
  pair = omega[omega %% 2 == 0],
  impair = omega[omega %% 2 != 0],
  sup4 = omega[omega > 4],
  six = omega[omega == 6],
  all = omega,
  none = integer(0)
)
issue_initiale <- 4L
stopifnot(issue_initiale %in% omega,
          all(vapply(evenements, function(a) all(a %in% omega), logical(1))))

# Convertir les vecteurs d'entiers en tableaux JavaScript.
js_array <- function(x) paste0("[", paste(x, collapse = ","), "]")
js_events <- paste0("{", paste(paste0('"', names(evenements), '":',
  vapply(evenements, js_array, character(1))), collapse = ","), "}")

template <- r"---(<!DOCTYPE html>
<html lang="fr"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Figure 1.1 — De l’expérience aléatoire à l’événement</title>
<style>
:root{color-scheme:light;--ink:#14354d;--muted:#526474;--blue:#2b719e;--bluebg:#e8f3f8;--orange:#c66a19;--orangebg:#fff0df;--line:#b8ccd9}*{box-sizing:border-box}body{font-family:system-ui,-apple-system,Segoe UI,sans-serif;margin:0;background:#f7fafc;color:var(--ink);line-height:1.55}main{max-width:1040px;margin:auto;padding:30px 22px}h1{font-size:clamp(1.4rem,3vw,2rem);line-height:1.25;margin:0 0 9px}h2{font-size:1.12rem;margin:0 0 9px}.lead{color:var(--muted);margin:0 0 25px}.diagram{display:grid;grid-template-columns:minmax(180px,1fr) minmax(0,2fr);gap:16px}.experiment,.universe{border:1px solid var(--line);border-radius:14px;background:white;padding:20px}.experiment{background:#edf4f8;text-align:center;display:flex;flex-direction:column;align-items:center;justify-content:center}.die{width:104px;height:104px;display:grid;grid-template-columns:repeat(3,1fr);grid-template-rows:repeat(3,1fr);gap:5px;padding:12px;border:3px solid var(--ink);border-radius:18px;background:white;margin:12px 0}.pip{width:16px;height:16px;border-radius:50%;background:var(--ink);align-self:center;justify-self:center}.empty{visibility:hidden}.experiment p{margin:4px 0 12px;color:var(--muted)}button,select{font:inherit;border-radius:8px;border:1px solid var(--line);padding:9px 12px;background:white;color:var(--ink)}button{cursor:pointer}button.primary{background:var(--ink);color:white;border-color:var(--ink);font-weight:650}button:hover{filter:brightness(.96)}button:focus-visible,select:focus-visible,summary:focus-visible{outline:3px solid #d98d3e;outline-offset:3px}.universe{border:2px solid var(--ink)}.control{display:flex;flex-wrap:wrap;align-items:center;gap:9px;margin:12px 0}.event{border:2px solid var(--blue);background:var(--bluebg);border-radius:12px;padding:15px;margin-top:12px}.outside{padding:4px 12px 0}.outcomes{display:flex;flex-wrap:wrap;gap:10px;min-height:48px;align-items:center;margin:8px 0 0}.outcome{width:48px;height:48px;border:2px solid var(--blue);border-radius:50%;display:grid;place-items:center;font-size:1.2rem;font-weight:650;background:white;padding:0}.outcome.selected{border:3px solid var(--orange);background:var(--orangebg);color:#743705}.label{font-weight:650;font-size:.96rem}.status{margin:16px 0 0;border-left:4px solid var(--orange);padding:12px 15px;background:var(--orangebg);border-radius:5px;font-size:1.08rem}.muted{color:var(--muted);font-size:.9rem}.equation{font-family:ui-serif,Georgia,serif;font-size:1.12rem;margin:5px 0 12px}details{border:1px solid var(--line);border-radius:10px;background:white;margin:20px 0;padding:13px 15px}summary{cursor:pointer;font-weight:650}pre{white-space:pre-wrap;overflow-wrap:anywhere;background:#edf4f8;padding:14px;border-radius:6px;font-size:.9rem}a{color:var(--blue)}@media(max-width:640px){main{padding:22px 14px}.diagram{grid-template-columns:1fr}.experiment,.universe{padding:16px}.outcome{width:44px;height:44px}}
</style></head><body><main>
<h1>Figure 1.1 — De l’expérience aléatoire à l’événement</h1>
<p class="lead">Lancez le dé ou choisissez une issue. Modifiez l’événement et observez si l’issue réalisée lui appartient.</p>
<div class="diagram"><section class="experiment"><h2>Expérience aléatoire</h2><div id="die" class="die" role="img" aria-label="Dé affichant 4"></div><p>Lancer un dé équilibré une fois</p><button class="primary" id="roll">Lancer le dé</button><button id="reset" style="margin-top:8px">Réinitialiser</button></section>
<section class="universe"><h2>Univers Ω</h2><div class="equation" id="omega"></div><div class="control"><label for="event">Choisir l’événement A :</label><select id="event"><option value="pair">Obtenir un nombre pair</option><option value="impair">Obtenir un nombre impair</option><option value="sup4">Obtenir un nombre supérieur à 4</option><option value="six">Obtenir 6</option><option value="all">Événement certain</option><option value="none">Événement impossible</option></select></div><div class="outside"><span class="label">Autres issues (hors de A)</span><div class="outcomes" id="outside"></div></div><div class="event"><span class="label">Événement A ⊆ Ω</span><div class="equation" id="eventset"></div><div class="outcomes" id="inside"></div></div></section></div>
<div class="status" role="status" aria-live="polite" id="status"></div><p class="muted">Les pastilles bleues appartiennent à l’univers ; le fond bleu délimite A et la pastille orange indique l’issue observée. Un clic sur une pastille impose une issue à titre d’illustration ; un lancer la simule aléatoirement. L’hypothèse d’un dé équilibré concerne uniquement la simulation.</p>
<details><summary>Afficher le code R — construction du modèle probabiliste</summary><pre><code>@@R_LOGIC@@</code></pre><p class="muted">Le script complet reproduit cette page HTML ; les interactions s’exécutent en JavaScript dans le navigateur, sans serveur R.</p><a href="figure-1-1.R" download>Code R complet (.R)</a></details>
</main><script>
"use strict";
const omega=@@OMEGA@@;const events=@@EVENTS@@;let observed=@@DEFAULT@@;
const el=id=>document.getElementById(id);
const pips={1:[4],2:[0,8],3:[0,4,8],4:[0,2,6,8],5:[0,2,4,6,8],6:[0,2,3,5,6,8]};
const repr=x=>x.length?"{"+x.join(", ")+"}":"∅";
function appendOutcome(parent,n){
 const b=document.createElement("button");b.type="button";b.className="outcome"+(n===observed?" selected":"");b.textContent=n;b.setAttribute("aria-label","Choisir l'issue "+n);b.setAttribute("aria-pressed",String(n===observed));
 b.addEventListener("click",()=>{observed=n;render();const selected=document.querySelector(".outcome.selected");if(selected)selected.focus()});parent.appendChild(b)
}
function render(){
 const a=events[el("event").value];const member=a.includes(observed);
 el("omega").textContent="Ω = "+repr(omega);el("eventset").textContent="A = "+repr(a);
 el("inside").replaceChildren();el("outside").replaceChildren();
 omega.forEach(n=>appendOutcome(a.includes(n)?el("inside"):el("outside"),n));
 if(!a.length)el("inside").textContent="Aucune issue";
 if(a.length===omega.length)el("outside").textContent="Aucune issue";
 el("die").replaceChildren();for(let i=0;i<9;i++){const p=document.createElement("span");p.className="pip"+(pips[observed].includes(i)?"":" empty");el("die").appendChild(p)}
 el("die").setAttribute("aria-label","Dé affichant "+observed);
 el("status").textContent="Issue observée : ω = "+observed+" ; "+observed+(member?" ∈ A. L’événement A est réalisé.":" ∉ A. L’événement A n’est pas réalisé.")+" Dans les deux cas, ω ∈ Ω.";
}
el("event").addEventListener("change",render);el("roll").addEventListener("click",()=>{observed=omega[Math.floor(Math.random()*omega.length)];render()});el("reset").addEventListener("click",()=>{el("event").value="pair";observed=@@DEFAULT@@;render()});render();
</script></body></html>)---"
logique <- r"---(# Définir l'univers et les événements
omega <- 1:6
evenements <- list(
  pair = omega[omega %% 2 == 0],
  impair = omega[omega %% 2 != 0],
  sup4 = omega[omega > 4],
  six = omega[omega == 6],
  all = omega,
  none = integer(0)
)

# Exemple initial (comme dans la figure du manuel)
issue <- 4L
A <- evenements$pair
issue %in% omega  # TRUE
issue %in% A      # TRUE

# Simuler un lancer d'un dé équilibré
issue <- sample(omega, size = 1L)
issue %in% A      # TRUE ou FALSE)---"
escape_html <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  gsub(">", "&gt;", x, fixed = TRUE)
}
page <- template
page <- gsub("@@OMEGA@@", js_array(omega), page, fixed = TRUE)
page <- gsub("@@EVENTS@@", js_events, page, fixed = TRUE)
page <- gsub("@@DEFAULT@@", as.character(issue_initiale), page, fixed = TRUE)
page <- gsub("@@R_LOGIC@@", escape_html(logique), page, fixed = TRUE)

# Enregistrer la page à côté du script.
args <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script <- if (length(args)) sub("^--file=", "", args[1]) else "figures/figure-1-1.R"
dest <- file.path(dirname(script), "figure-1-1.html")
dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
writeLines(enc2utf8(page), dest, useBytes = TRUE)
message("Figure enregistrée : ", dest)
