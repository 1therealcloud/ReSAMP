.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ColBox__set
.text segment byte public use32 'CODE'
ColBox__set:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 0Ch]
mov esi, dword ptr [eax]
lea edx, [ecx + 0Ch]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov dl, byte ptr [esp + 010h]
mov al, byte ptr [esp + 014h]
mov byte ptr [ecx + 018h], dl
mov dl, byte ptr [esp + 018h]
mov byte ptr [ecx + 019h], al
mov byte ptr [ecx + 01Ah], dl
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
