.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleePoint__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexSmartFleePoint__scalar_dtor
public loc_65d278
.text segment byte public use32 'CODE'
CTaskComplexSmartFleePoint__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexSmartFleePoint__dtor
test byte ptr [esp + 8], 1
je short loc_65d278
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_65d278:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
