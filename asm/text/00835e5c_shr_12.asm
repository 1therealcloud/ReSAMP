.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___shr_12
.text segment byte public use32 'CODE'
___shr_12:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 4]
push esi
push edi
mov edi, ecx
mov esi, edx
shr ecx, 1
shl esi, 01Fh
or ecx, esi
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [eax]
shl edi, 01Fh
shr ecx, 1
or ecx, edi
shr edx, 1
pop edi
mov dword ptr [eax + 8], edx
mov dword ptr [eax], ecx
pop esi
ret
.text ends
end
