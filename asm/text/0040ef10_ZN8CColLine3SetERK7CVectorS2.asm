.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CColLine3SetERK7CVectorS2_
.text segment byte public use32 'CODE'
_ZN8CColLine3SetERK7CVectorS2_:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx]
add ecx, 010h
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
