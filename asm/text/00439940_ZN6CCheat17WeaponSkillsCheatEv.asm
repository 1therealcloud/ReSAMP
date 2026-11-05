.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12SetStatValueEtf:near
public _ZN6CCheat17WeaponSkillsCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat17WeaponSkillsCheatEv:
push 0447A0000h
push 045h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 046h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 047h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 048h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 049h
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 04Ah
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 04Bh
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 04Ch
call near ptr _ZN6CStats12SetStatValueEtf
add esp, 040h
push 0447A0000h
push 04Dh
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 04Eh
call near ptr _ZN6CStats12SetStatValueEtf
push 0447A0000h
push 04Fh
call near ptr _ZN6CStats12SetStatValueEtf
add esp, 018h
ret
db 090h,090h,090h,090h,090h
.text ends
end
