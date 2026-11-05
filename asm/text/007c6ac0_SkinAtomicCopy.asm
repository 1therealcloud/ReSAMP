.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978a4:byte
public _SkinAtomicCopy
.text segment byte public use32 'CODE'
_SkinAtomicCopy:
mov ecx, dword ptr ds:[unk_c978a4]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + eax*1]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + eax*1], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
