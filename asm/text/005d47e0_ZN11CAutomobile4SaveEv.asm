.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN8CVehicle4SaveEv:near
public _ZN11CAutomobile4SaveEv
.text segment byte public use32 'CODE'
_ZN11CAutomobile4SaveEv:
push esi
mov esi, ecx
call near ptr _ZN8CVehicle4SaveEv
push 018h
add esi, 05A0h
push esi
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
mov al, 1
pop esi
ret
db 090h,090h,090h
.text ends
end
