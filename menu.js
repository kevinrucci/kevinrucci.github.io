// Opens and closes the menu on small screens
var b=document.querySelector('.menu'),n=document.getElementById('nav');
b.addEventListener('click',function(){var o=n.classList.toggle('open');b.setAttribute('aria-expanded',o)});
n.addEventListener('click',function(){n.classList.remove('open');b.setAttribute('aria-expanded',false)});
