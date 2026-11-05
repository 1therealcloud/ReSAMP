.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwBBoxInitialize
.text segment byte public use32 'CODE'
_RwBBoxInitialize:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
push edi
lea edx, [eax + 0Ch]
mov edi, dword ptr [esi]
mov dword ptr [edx], edi
mov edi, dword ptr [esi + 4]
mov dword ptr [edx + 4], edi
pop edi
mov esi, dword ptr [esi + 8]
mov dword ptr [edx + 8], esi
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
pop esi
mov dword ptr [edx + 8], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
