.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CColLineC2ERK7CVectorS2_
.text segment byte public use32 'CODE'
_ZN8CColLineC2ERK7CVectorS2_:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 0Ch]
mov esi, dword ptr [ecx]
lea edx, [eax + 010h]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
