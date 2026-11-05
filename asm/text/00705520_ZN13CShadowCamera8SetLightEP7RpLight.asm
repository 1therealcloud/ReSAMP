.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixUpdateP11RwMatrixTag:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _ZN13CShadowCamera8SetLightEP7RpLight
.text segment byte public use32 'CODE'
_ZN13CShadowCamera8SetLightEP7RpLight:
mov edx, dword ptr [esp + 4]
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
mov edi, dword ptr [eax + 4]
mov eax, dword ptr [edx + 4]
add eax, 010h
mov edx, eax
mov ebp, dword ptr [edx]
lea ecx, [edi + 010h]
mov ebx, ecx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
lea edx, [eax + 010h]
mov ebp, dword ptr [edx]
lea ebx, [ecx + 010h]
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
add eax, 020h
mov ebx, dword ptr [eax]
lea edx, [ecx + 020h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ebx
mov eax, dword ptr [eax + 8]
push ecx
mov dword ptr [edx + 8], eax
call near ptr _Z14RwMatrixUpdateP11RwMatrixTag
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov eax, dword ptr [esi]
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
ret 4
.text ends
end
