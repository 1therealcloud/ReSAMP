.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld15ms_aLodPtrListsE:byte
public _sub_4072C0
.text segment byte public use32 'CODE'
_sub_4072C0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
imul eax, eax, 01Eh
add eax, ecx
lea eax, [eax*4 + _ZN6CWorld15ms_aLodPtrListsE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
