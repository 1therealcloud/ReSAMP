.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi:near
extern _ZN8CVehicle4LoadEv:near
public _ZN11CAutomobile4LoadEv
.text segment byte public use32 'CODE'
_ZN11CAutomobile4LoadEv:
push esi
mov esi, ecx
call near ptr _ZN8CVehicle4LoadEv
push 018h
add esi, 05A0h
push esi
call near ptr _ZN19CGenericGameStorage23_LoadDataFromWorkBufferEPvi
add esp, 8
mov al, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
