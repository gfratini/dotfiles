[window]
padding = { x=5, y=5 }
dynamic_padding = true
decorations = "Buttonless"
dynamic_title  = true
option_as_alt = "Both"
opacity = 0.80


[font]
size = {{ font_size }}
normal.family =  "{{ font }}"

[keyboard]
bindings = [
		{ key = "Right", mods = "Option", chars = "\u001BF" },
		{ key = "Left", mods = "Option", chars = "\u001BB" },
]

[colors.primary]
background = '#{{ background }}'
foreground = '#{{ foregroung }}'


[colors.normal]
black   = '#{{ black }}'
red     = '#{{ red }}'
green   = '#{{ green }}'
yellow  = '#{{ yellow }}'
blue    = '#{{ blue }}'
magenta = '#{{ purple }}'
cyan    = '#{{ cyan }}'
white   = '#{{ white }}'

