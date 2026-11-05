.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gMatrixList:byte
extern unk_b742d8:byte
public _ZN10CPlaceable16FreeStaticMatrixEv
.text segment byte public use32 'CODE'
_ZN10CPlaceable16FreeStaticMatrixEv:
mov eax, dword ptr [ecx + 014h]
mov ecx, dword ptr [eax + 050h]
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [ecx + 04Ch], edx
mov ecx, dword ptr [eax + 04Ch]
mov edx, dword ptr [eax + 050h]
mov dword ptr [ecx + 050h], edx
mov ecx, dword ptr ds:[unk_b742d8]
mov dword ptr [eax + 050h], ecx
mov edx, dword ptr ds:[unk_b742d8]
mov dword ptr [edx + 04Ch], eax
mov dword ptr [eax + 04Ch], offset gMatrixList
mov dword ptr ds:[unk_b742d8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
