.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexUseMobilePhone__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexUseMobilePhone__scalar_dtor
public loc_639678
.text segment byte public use32 'CODE'
CTaskComplexUseMobilePhone__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexUseMobilePhone__dtor
test byte ptr [esp + 8], 1
je short loc_639678
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_639678:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
