.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
public _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
.text segment byte public use32 'CODE'
_ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
push edi
mov edi, dword ptr [esp + 0Ch]
push eax
push ecx
push edx
mov ecx, edi
call near ptr _ZN7CMatrix12SetTranslateEfff
mov eax, dword ptr [esi + 0Ch]
push eax
mov ecx, edi
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
