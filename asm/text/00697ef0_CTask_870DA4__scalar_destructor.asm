.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870DA4__destructor:near
extern _ZN5CTaskdlEPv:near
public CTask_870DA4__scalar_destructor
public loc_697f08
.text segment byte public use32 'CODE'
CTask_870DA4__scalar_destructor:
push esi
mov esi, ecx
call near ptr CTask_870DA4__destructor
test byte ptr [esp + 8], 1
je short loc_697f08
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_697f08:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
