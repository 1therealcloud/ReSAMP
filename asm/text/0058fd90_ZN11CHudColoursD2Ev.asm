.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAD2Ev:near
extern __vector_destructor:near
public _ZN11CHudColoursD2Ev
.text segment byte public use32 'CODE'
_ZN11CHudColoursD2Ev:
push offset _ZN5CRGBAD2Ev
push 0Fh
push 4
push ecx
call near ptr __vector_destructor
ret
.text ends
end
