.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
public _ZNK16CEventGroupEvent15AffectsPedGroupEP9CPedGroup
.text segment byte public use32 'CODE'
_ZNK16CEventGroupEvent15AffectsPedGroupEP9CPedGroup:
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [esp + 4]
push eax
add ecx, 8
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
setne al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
