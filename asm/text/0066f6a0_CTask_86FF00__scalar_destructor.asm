.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexAvoidEntity__dtor:near
extern _ZN5CTaskdlEPv:near
public CTask_86FF00__scalar_destructor
public loc_66f6b8
.text segment byte public use32 'CODE'
CTask_86FF00__scalar_destructor:
push esi
mov esi, ecx
call near ptr CTaskComplexAvoidEntity__dtor
test byte ptr [esp + 8], 1
je short loc_66f6b8
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_66f6b8:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
