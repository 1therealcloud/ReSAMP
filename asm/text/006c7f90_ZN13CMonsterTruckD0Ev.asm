.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CMonsterTruckD2Ev:near
extern _ZN8CVehicledlEPv:near
public _ZN13CMonsterTruckD0Ev
public loc_6c7fa8
.text segment byte public use32 'CODE'
_ZN13CMonsterTruckD0Ev:
push esi
mov esi, ecx
call near ptr _ZN13CMonsterTruckD2Ev
test byte ptr [esp + 8], 1
je short loc_6c7fa8
push esi
call near ptr _ZN8CVehicledlEPv
add esp, 4
loc_6c7fa8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
