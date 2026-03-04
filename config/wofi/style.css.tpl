@define-color bg #{{ background }};
@define-color fg #{{ foreground }};
@define-color accent  #{{ accent }};
@define-color hover_bg #{{ hover_bg }};
@define-color selected #{{ selected }};

* {
    font-family: '{{ font }}';
    font-size: {{ font_size }};
 }

 window {
    margin: 0px;
    padding: 10px;
	border-radius: 0px;
	background-color: @bg;
 }

 #inner-box {
    margin: 5px;
    padding: 10px;
    border: none;
    border-radius: 5px;
    background-color: @bg;
 }


 #outer-box {
    margin: 5px;
    padding: 10px;
    border: none;
    background-color: @bg;
    border-radius: 5px;
 }

 #scroll {
    margin: 0px;
    padding: 10px;
    border: none;
 }

 #input {
    margin: 10px 25px 10px 25px;
    padding: 10px;
    color: @accent;
    background-color: @bg;
    border: 2px solid @accent;
    border-radius: 5px;
 }

 #text {
    margin: 5px;
    padding: 10px;
    border: none;
    color: @fg;
 }

#entry:selected {
   background-color: @bg;
   border: 1px solid @selected;
   border-radius: 5px;
}

 #entry:selected #text {
    color: @fg;
 }

 image {
   margin-left: 10px;
 }

#input > image.right {
	-gtk-icon-transform:scaleX(0);
}
