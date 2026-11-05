.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexDriveFireTruck__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexDriveFireTruck__scalar_dtor
public loc_65a238
.text segment byte public use32 'CODE'
CTaskComplexDriveFireTruck__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexDriveFireTruck__dtor
test byte ptr [esp + 8], 1
je short loc_65a238
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_65a238:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
