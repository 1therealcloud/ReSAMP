.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDrivePointRoute__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexDrivePointRoute__scalar_dtor
public loc_645368
.text segment byte public use32 'CODE'
CTaskComplexDrivePointRoute__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexDrivePointRoute__dtor
test byte ptr [esp + 8], 1
je short loc_645368
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_645368:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
