.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_6682d0:near
public CTaskComplexMoveGoToPointAndStandStill__m24
public loc_66dc61
.text segment byte public use32 'CODE'
CTaskComplexMoveGoToPointAndStandStill__m24:
and byte ptr [ecx + 024h], 0FBh
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
push eax
je short loc_66dc61
push 02C0h
call near ptr sub_6682d0
ret 4
loc_66dc61:
push 0384h
call near ptr sub_6682d0
ret 4
db 090h,090h
.text ends
end
