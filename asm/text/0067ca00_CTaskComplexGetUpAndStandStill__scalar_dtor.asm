.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexGetUpAndStandStill__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexGetUpAndStandStill__scalar_dtor
public loc_67ca18
.text segment byte public use32 'CODE'
CTaskComplexGetUpAndStandStill__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexGetUpAndStandStill__dtor
test byte ptr [esp + 8], 1
je short loc_67ca18
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_67ca18:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
