---
---

for item in document.querySelectorAll('li.box')
  label = document.createElement 'label'
  box = document.createElement 'input'
  box.type = 'checkbox'
  label.appendChild box
  label.appendChild item.firstChild while item.firstChild
  item.appendChild label
