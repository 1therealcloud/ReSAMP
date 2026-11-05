.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN31CTaskComplexCarSlowBeDraggedOutD2Ev:near
extern _ZN5CTaskdlEPv:near
public _ZN31CTaskComplexCarSlowBeDraggedOutD0Ev
public loc_64e2b8
.text segment byte public use32 'CODE'
_ZN31CTaskComplexCarSlowBeDraggedOutD0Ev:
push esi
mov esi, ecx
call near ptr _ZN31CTaskComplexCarSlowBeDraggedOutD2Ev
test byte ptr [esp + 8], 1
je short loc_64e2b8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_64e2b8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
