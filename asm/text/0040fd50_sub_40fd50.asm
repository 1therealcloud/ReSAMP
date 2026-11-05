.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_40fd50
.text segment byte public use32 'CODE'
sub_40fd50:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0Ch], eax
push esi
mov esi, dword ptr [edx]
mov eax, ecx
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [edx]
lea eax, [ecx + 014h]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 014h]
mov dl, byte ptr [esp + 018h]
mov dword ptr [ecx + 020h], eax
mov al, byte ptr [esp + 01Ch]
mov byte ptr [ecx + 010h], dl
mov dl, byte ptr [esp + 020h]
mov byte ptr [ecx + 011h], al
mov byte ptr [ecx + 012h], dl
pop esi
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
