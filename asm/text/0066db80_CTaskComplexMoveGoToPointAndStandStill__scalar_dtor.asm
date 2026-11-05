.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexMoveGoToPointAndStandStill__dtor:near
extern _ZN5CTaskdlEPv:near
public CTaskComplexMoveGoToPointAndStandStill__scalar_dtor
public loc_66db98
.text segment byte public use32 'CODE'
CTaskComplexMoveGoToPointAndStandStill__scalar_dtor:
push esi
mov esi, ecx
call near ptr CTaskComplexMoveGoToPointAndStandStill__dtor
test byte ptr [esp + 8], 1
je short loc_66db98
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_66db98:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
