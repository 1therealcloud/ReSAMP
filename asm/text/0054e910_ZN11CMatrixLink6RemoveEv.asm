.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CMatrixLink6RemoveEv
.text segment byte public use32 'CODE'
_ZN11CMatrixLink6RemoveEv:
mov eax, dword ptr [ecx + 050h]
mov edx, dword ptr [ecx + 04Ch]
mov dword ptr [eax + 04Ch], edx
mov eax, dword ptr [ecx + 04Ch]
mov ecx, dword ptr [ecx + 050h]
mov dword ptr [eax + 050h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
