.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFleeShooting__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexFleeShooting__scalar_dtor
public loc_65d2b8
.text segment byte public use32 'CODE'
CTaskComplexFleeShooting__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexFleeShooting__dtor
test byte ptr [esp + 8], 1
je short loc_65d2b8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_65d2b8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
