.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CVector12FromMultiplyERK7CMatrixRKS_:near
public _sub_5E96C0
.text segment byte public use32 'CODE'
_sub_5E96C0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
push eax
push ecx
mov ecx, dword ptr [esp + 014h]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
