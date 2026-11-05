.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleJumpInAir__dtor:near
extern _ZN5CTaskdlEPv:near
public sub_67d340
public loc_67d358
.text segment byte public use32 'CODE'
sub_67d340:
push esi
mov esi, ecx
call near ptr CTaskSimpleJumpInAir__dtor
test byte ptr [esp + 8], 1
je short loc_67d358
push esi
call near ptr _ZN5CTaskdlEPv
add esp, 4
loc_67d358:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
