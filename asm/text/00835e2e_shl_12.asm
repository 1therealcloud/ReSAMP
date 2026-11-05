.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___shl_12
.text segment byte public use32 'CODE'
___shl_12:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
mov ecx, esi
add esi, esi
push edi
mov edi, dword ptr [eax + 4]
shr ecx, 01Fh
mov dword ptr [eax], esi
lea esi, [edi + edi*1]
or esi, ecx
mov ecx, dword ptr [eax + 8]
mov edx, edi
shr edx, 01Fh
shl ecx, 1
or ecx, edx
pop edi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], ecx
pop esi
ret
.text ends
end
