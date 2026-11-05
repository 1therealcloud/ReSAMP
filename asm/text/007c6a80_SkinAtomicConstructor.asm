.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978a4:byte
public _SkinAtomicConstructor
.text segment byte public use32 'CODE'
_SkinAtomicConstructor:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c978a4]
add ecx, eax
mov dword ptr [ecx], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
