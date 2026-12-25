---
---

all = (selector) -> document.querySelectorAll selector

toggle = document.querySelector '.navbar-toggle'
if toggle
  toggle.addEventListener 'click', ->
    open = document.querySelector(toggle.getAttribute('data-target')).classList.toggle 'in'
    toggle.setAttribute 'aria-expanded', String(open)

top = document.getElementById 'back-to-top'
if top
  window.addEventListener 'scroll', ->
    top.style.display = if window.pageYOffset != 0 then 'block' else 'none'
  top.addEventListener 'click', -> window.scrollTo top: 0, behavior: 'smooth'

# Portfolio grid size buttons
for button in all('[data-cols]')
  do (button) ->
    button.addEventListener 'click', ->
      for project in all('#portfolio-items .project')
        project.classList.remove 'col-sm-3', 'col-sm-4', 'col-sm-6'
        project.classList.add button.getAttribute('data-cols')

nav = document.getElementById 'main-nav'
selected = nav and nav.getAttribute('data-selected')
if selected
  item.classList.add 'active' for item in all("#main-nav > li[data-id='" + selected + "']")
