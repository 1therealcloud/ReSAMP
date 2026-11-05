.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleCarCloseDoorFromOutside__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskSimpleCarCloseDoorFromOutside__scalar_dtor
public loc_64b018
.text segment byte public use32 'CODE'
CTaskSimpleCarCloseDoorFromOutside__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskSimpleCarCloseDoorFromOutside__dtor
test byte ptr [esp + 8], 1
je short loc_64b018
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_64b018:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
