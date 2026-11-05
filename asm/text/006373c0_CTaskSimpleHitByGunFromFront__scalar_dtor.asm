.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86DC10__destructor:near
extern _ZN5CTaskdlEPv:near
public CTaskSimpleHitByGunFromFront__scalar_dtor
public loc_6373d8
.text segment byte public use32 'CODE'
CTaskSimpleHitByGunFromFront__scalar_dtor:
push esi
mov esi, ecx
call near ptr _CTask_86DC10__destructor
test byte ptr [esp + 8], 1
je short loc_6373d8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_6373d8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
