.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixCreatev:near
public _ZN10FxSystem_c16CopyParentMatrixEv
.text segment byte public use32 'CODE'
_ZN10FxSystem_c16CopyParentMatrixEv:
push ebx
push esi
mov ebx, ecx
mov esi, dword ptr [ebx + 0Ch]
push edi
call near ptr _Z14RwMatrixCreatev
mov dword ptr [ebx + 0Ch], eax
mov edi, eax
mov ecx, 010h
rep movsd
mov al, byte ptr [ebx + 062h]
pop edi
or al, 1
pop esi
mov byte ptr [ebx + 062h], al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
