.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
public _ZN7CMatrixC2EP11RwMatrixTagb
.text segment byte public use32 'CODE'
_ZN7CMatrixC2EP11RwMatrixTagb:
mov eax, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
push eax
push ecx
mov ecx, esi
mov dword ptr [esi + 040h], 0
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
