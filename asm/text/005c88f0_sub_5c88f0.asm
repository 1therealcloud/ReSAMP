.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fflush:near
extern _fwrite:near
public sub_5c88f0
public loc_5c892e
public loc_5c8955
.text segment byte public use32 'CODE'
sub_5c88f0:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov ebx, dword ptr [edi + 018h]
mov eax, dword ptr [ebx + 4]
mov esi, 01000h
sub esi, eax
je short loc_5c892e
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebx + 018h]
push eax
push esi
push 1
push ecx
call near ptr _fwrite
add esp, 010h
cmp eax, esi
je short loc_5c892e
mov edx, dword ptr [edi]
mov dword ptr [edx + 014h], 025h
mov eax, dword ptr [edi]
push edi
call dword ptr [eax]
add esp, 4
loc_5c892e:
mov ecx, dword ptr [ebx + 014h]
push ecx
call near ptr _fflush
mov edx, dword ptr [ebx + 014h]
mov al, byte ptr [edx + 0Ch]
add esp, 4
test al, 020h
je short loc_5c8955
mov eax, dword ptr [edi]
mov dword ptr [eax + 014h], 025h
mov ecx, dword ptr [edi]
push edi
call dword ptr [ecx]
add esp, 4
loc_5c8955:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
