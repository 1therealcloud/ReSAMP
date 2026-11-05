.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F5_TK:byte
public _Z24TxdParentCopyConstructorPvPKvii
.text segment byte public use32 'CODE'
_Z24TxdParentCopyConstructorPvPKvii:
mov ecx, dword ptr ds:[_pl253F2F5_TK]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx + eax*1]
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + eax*1], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
