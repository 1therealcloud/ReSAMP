.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12SetStatValueEtf:near
public _ZN6CCheat18VehicleSkillsCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat18VehicleSkillsCheatEv:
push 0447A0000h
push 0A0h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 0DFh
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 0E5h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 0E6h
call near ptr _ZN6CStats12SetStatValueEtf
add esp, 020h
ret
.text ends
end
