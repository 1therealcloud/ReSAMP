.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978a4:byte
public _RpSkinAtomicSetHAnimHierarchy
.text segment byte public use32 'CODE'
_RpSkinAtomicSetHAnimHierarchy:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c978a4]
mov ecx, dword ptr [esp + 8]
mov dword ptr [edx + eax*1], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
