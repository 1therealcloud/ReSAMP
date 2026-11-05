.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN29CTaskComplexProstituteSolicitD2Ev:near
extern _ZN5CTaskdlEPv:near
public _ZN29CTaskComplexProstituteSolicitD0Ev
public loc_664ab8
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicitD0Ev:
push esi
mov esi, ecx
call near ptr _ZN29CTaskComplexProstituteSolicitD2Ev
test byte ptr [esp + 8], 1
je short loc_664ab8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_664ab8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
