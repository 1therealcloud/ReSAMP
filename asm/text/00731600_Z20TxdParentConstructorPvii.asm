.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F5_TK:byte
public _Z20TxdParentConstructorPvii
.text segment byte public use32 'CODE'
_Z20TxdParentConstructorPvii:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[_pl253F2F5_TK]
mov dword ptr [ecx + eax*1], 0
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
