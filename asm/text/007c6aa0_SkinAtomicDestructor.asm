.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978a4:byte
public _SkinAtomicDestructor
public loc_7c6ab7
.text segment byte public use32 'CODE'
_SkinAtomicDestructor:
mov ecx, dword ptr ds:[unk_c978a4]
mov eax, dword ptr [esp + 4]
cmp dword ptr [ecx + eax*1], 0
je short loc_7c6ab7
mov dword ptr [ecx + eax*1], 0
loc_7c6ab7:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
