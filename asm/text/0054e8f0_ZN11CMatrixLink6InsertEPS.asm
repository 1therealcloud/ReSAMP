.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11CMatrixLink6InsertEPS_
.text segment byte public use32 'CODE'
_ZN11CMatrixLink6InsertEPS_:
mov edx, dword ptr [ecx + 050h]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + 050h], edx
mov edx, dword ptr [ecx + 050h]
mov dword ptr [edx + 04Ch], eax
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [ecx + 050h], eax
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
