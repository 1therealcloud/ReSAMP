.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5374B0
.text segment byte public use32 'CODE'
_sub_5374B0:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx + 024h], edx
push esi
add eax, 4
mov esi, eax
push edi
mov edi, dword ptr [esi]
lea edx, [ecx + 018h]
mov dword ptr [edx], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [edx + 4], edi
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + 8], esi
add eax, 0Ch
mov edx, eax
mov edi, dword ptr [edx]
mov esi, ecx
mov dword ptr [esi], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [esi + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 8], edx
add eax, 0Ch
mov edx, dword ptr [eax]
add ecx, 0Ch
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
pop edi
mov dword ptr [ecx + 8], eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
