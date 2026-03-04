@define-color background #{{ background }};
@define-color hover-background #{{ hover_bg }};
@define-color text #{{ foreground }};
@define-color borders #{{ accent }};
@define-color focused #{{ hover_fg }};
@define-color selected #{{ selected }};
@define-color error #{{ error }};

* {
  font-family: "{{ font }}, Material Design Icons";
  font-size: {{ font_size }};
}

#custom-openbracket,
#custom-closebracket {
  margin: 0 5px;
}

window#waybar {
  background-color: transparent;
  border-bottom: 0;
  color: @text;
  transition: background-color 0.5s;
}

window#waybar.hidden {
  opacity: 0.2;
}

window#waybar.empty #window {
  background-color: transparent;
}

.modules-left {
  margin: 5px 0 0 5px;
  padding: 0 0 0 7px;
  background-color: @background;
  border: 2px solid @borders;
}

.modules-center {
  margin: 5px 0 0 0;
  padding: 0 10px 0 10px;
  background-color: @background;
  border: 2px solid @borders;
}

.modules-right {
  margin: 5px 5px 0 0;
  padding: 0 10px 0 10px;
  background-color: @background;
  border: 2px solid @borders;
}


button {
  border: none;
}


#custom-arch,
#custom-powerprofile,
#custom-themeswitcher {
  padding-right: 10px;
  padding-left: 5px;
  font-size: 15px;
  border-radius: 8px;
}

#custom-arch:hover {
  color: @hover_fg;
}

#custom-powerprofile:hover {
  color: @hover_fg;
}

#custom-themeswitcher:hover {
  color: @hover_fg;
}

#workspaces button {
  min-width: 0;
  padding: 0 8px 0 8px;
  background-color: transparent;
  color: @text;
  border-radius: 0;
}

#workspaces button:hover {
  background-color: @hover-background;
}

#workspaces button.active {
  color: @selected;
  background-color: @hover-background;
}

#workspaces button.urgent {
  background-color: @error;
}

.modules-left>widget:first-child>#workspaces {
  margin-left: 0;
}

.modules-right>widget:last-child>#workspaces {
  margin-right: 0;
}

#mpris {
  margin: 0 0 0 5px;
  padding: 0 9px;
  background-color: @background;
  color: @text;
}

#window {
  padding: 0 5px;
}

#clock,
#battery,
#cpu,
#memory,
#custom-clipboard,
#custom-bluetooth,
#custom-vpn,
#network {
  padding: 0 10px;
}

#clock:hover,
#battery:hover,
#custom-cpu:hover,
#custom-clipboard:hover,
#custom-bluetooth:hover,
#network:hover,
#idle_inhibitor:hover,
#custom-swaync:hover,
#backlight:hover,
#custom-vpn:hover,
#wireplumber:hover {
  color: @hover_fg;
}

#idle_inhibitor {
  padding: 0 10px 0 0;
}

#custom-powerprofile {
  padding: 0 8px 0 4px;
}

#backlight,
#wireplumber {
  padding: 0 5px;
}

#battery.charging,
#battery.plugged {
  background-color: @selected ;
  color: @background;
}

#battery.critical:not(.charging) {
  background-color: @error;
  color: @text;
  animation: blink 0.5s steps(12) infinite alternate;
}

@keyframes blink {
  to {
    background-color: @hover-background;
    color: @text;
  }
}
