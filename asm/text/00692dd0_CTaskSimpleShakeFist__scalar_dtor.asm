.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870A94__destructor:near
extern _ZN5CTaskdlEPv:near
public CTaskSimpleShakeFist__scalar_dtor
public loc_692de8
.text segment byte public use32 'CODE'
CTaskSimpleShakeFist__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTask_870A94__destructor
test byte ptr [esp + 8], 1
je short loc_692de8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_692de8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
