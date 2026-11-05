.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSeekEntityAiming__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexSeekEntityAiming__scalar_dtor
public loc_695c18
.text segment byte public use32 'CODE'
CTaskComplexSeekEntityAiming__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexSeekEntityAiming__dtor
test byte ptr [esp + 8], 1
je short loc_695c18
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_695c18:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
