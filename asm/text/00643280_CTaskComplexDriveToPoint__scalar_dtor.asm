.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDriveToPoint__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexDriveToPoint__scalar_dtor
public loc_643298
.text segment byte public use32 'CODE'
CTaskComplexDriveToPoint__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexDriveToPoint__dtor
test byte ptr [esp + 8], 1
je short loc_643298
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_643298:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
