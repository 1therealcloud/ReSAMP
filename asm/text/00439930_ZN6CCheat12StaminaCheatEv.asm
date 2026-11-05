.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12SetStatValueEtf:near
public _ZN6CCheat12StaminaCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat12StaminaCheatEv:
push 0447A0000h
push 016h
call near ptr _ZN6CStats12SetStatValueEtf
add esp, 8
ret
.text ends
end
