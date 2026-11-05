.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4a4a10
public loc_4a4a40
public loc_4a4a67
public loc_4a4a71
.text segment byte public use32 'CODE'
sub_4a4a10:
xor eax, eax
push ebx
push esi
mov esi, dword ptr [esp + 020h]
mov ebx, ecx
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 024h], eax
mov byte ptr [esi + 028h], al
mov byte ptr [esi + 029h], al
movsx eax, byte ptr [ebx + 9]
push edi
movsx edi, byte ptr [ebx + 8]
cmp edi, eax
jge short loc_4a4a71
push ebp
mov ebp, dword ptr [esp + 020h]
mov edi, edi
loc_4a4a40:
mov ecx, dword ptr [ebx + 4]
mov ecx, dword ptr [ecx + edi*4]
test byte ptr [ecx + 5], 020h
je short loc_4a4a67
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr [esp + 024h]
push ebp
push eax
mov eax, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 028h]
push eax
call dword ptr [edx + 8]
loc_4a4a67:
movsx ecx, byte ptr [ebx + 9]
inc edi
cmp edi, ecx
jl short loc_4a4a40
pop ebp
loc_4a4a71:
pop edi
pop esi
pop ebx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
