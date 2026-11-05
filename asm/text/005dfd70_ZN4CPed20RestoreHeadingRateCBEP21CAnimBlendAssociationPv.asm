.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPed20RestoreHeadingRateCBEP21CAnimBlendAssociationPv
.text segment byte public use32 'CODE'
_ZN4CPed20RestoreHeadingRateCBEP21CAnimBlendAssociationPv:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 059Ch]
mov edx, dword ptr [ecx + 020h]
mov dword ptr [eax + 0560h], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
