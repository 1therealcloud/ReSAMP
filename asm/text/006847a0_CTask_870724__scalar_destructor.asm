.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870724__destructor:near
extern _ZN5CTaskdlEPv:near
public CTask_870724__scalar_destructor
public loc_6847b8
.text segment byte public use32 'CODE'
CTask_870724__scalar_destructor:
push esi
mov esi, ecx
call near ptr CTask_870724__destructor
test byte ptr [esp + 8], 1
je short loc_6847b8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_6847b8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
