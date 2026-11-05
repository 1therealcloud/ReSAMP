.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarOpenLockedDoorFromOutside__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskSimpleCarOpenLockedDoorFromOutside__scalar_dtor
public loc_64adf8
.text segment byte public use32 'CODE'
CTaskSimpleCarOpenLockedDoorFromOutside__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskSimpleCarOpenLockedDoorFromOutside__dtor
test byte ptr [esp + 8], 1
je short loc_64adf8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_64adf8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
