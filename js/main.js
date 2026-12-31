const $=s=>document.querySelector(s);
const menu=$('#menu'),nav=$('#nav');
menu.addEventListener('click',()=>menu.setAttribute('aria-expanded',nav.classList.toggle('open')));
addEventListener('scroll',()=>$('header').classList.toggle('scrolled',scrollY>8),{passive:true});
const form=$('#form');
form?.addEventListener('submit',e=>{
  e.preventDefault();
  const bad=[...form.elements].filter(el=>el.willValidate&&!(el.checkValidity()&&el.value.trim()));
  [...form.elements].forEach(el=>el.classList.toggle('bad',bad.includes(el)));
  if(bad.length){bad[0].focus();$('#status').textContent='Please complete the highlighted fields.';return;}
  // TODO: send to the backend with fetch() once it exists
  $('#status').textContent='Your details look good. Sending is not connected yet.';
});