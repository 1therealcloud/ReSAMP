.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
public _ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag
.text segment byte public use32 'CODE'
_ZNK7CMatrix14CopyToRwMatrixEP11RwMatrixTag:
mov eax, ecx
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [eax]
mov edx, esi
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
lea edx, [ecx + 010h]
mov edi, dword ptr [edx]
lea eax, [esi + 010h]
mov dword ptr [eax], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [eax + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
lea eax, [ecx + 020h]
mov edi, dword ptr [eax]
lea edx, [esi + 020h]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
add ecx, 030h
mov eax, dword ptr [ecx]
lea edx, [esi + 030h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
push esi
mov dword ptr [edx + 8], ecx
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
add esp, 4
pop edi
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
