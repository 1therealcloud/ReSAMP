.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7d26e0
public loc_7d2754
public loc_7d278a
public loc_7d27ea
.text segment byte public use32 'CODE'
sub_7d26e0:
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
push ebp
mov eax, dword ptr [ebx + 0D8h]
mov ebp, dword ptr [esp + 020h]
add eax, ebp
push esi
shl eax, 4
push edi
push eax
push ecx
call near ptr sub_7debd0
mov ecx, dword ptr [ebx + 0D8h]
mov esi, dword ptr [ebx + 0D4h]
shl ecx, 4
mov edx, ecx
mov edi, eax
shr ecx, 2
rep movsd
mov ecx, edx
mov dword ptr [esp + 01Ch], eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 0D4h]
mov ecx, dword ptr [esp + 024h]
push eax
push ecx
call near ptr sub_7dec70
xor eax, eax
add esp, 010h
cmp ebp, eax
mov dword ptr [ebx + 0D4h], eax
mov dword ptr [esp + 010h], eax
jle near ptr loc_7d27ea
mov ebp, dword ptr [esp + 024h]
loc_7d2754:
mov ebx, dword ptr [ebx + 0D8h]
mov eax, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
mov edi, dword ptr [ebp]
add ebx, eax
or ecx, 0FFFFFFFFh
shl ebx, 4
xor eax, eax
add ebx, esi
repne scasb
mov edi, dword ptr [esp + 01Ch]
not ecx
push ecx
push edi
call near ptr sub_7debd0
mov dword ptr [ebx], eax
mov ecx, dword ptr [ebp]
add esp, 8
mov esi, eax
loc_7d278a:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [esi], al
inc esi
test al, al
jne short loc_7d278a
mov edx, dword ptr [ebp + 0Ch]
shl edx, 4
push edx
push edi
call near ptr sub_7debd0
mov dword ptr [ebx + 8], eax
mov ecx, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 8]
mov edi, eax
shl ecx, 4
mov eax, ecx
add esp, 8
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 010h]
and ecx, 3
inc eax
rep movsb
mov ecx, dword ptr [ebp + 0Ch]
add ebp, 010h
mov dword ptr [ebx + 0Ch], ecx
mov dl, byte ptr [ebp - 0Ch]
mov ecx, dword ptr [esp + 028h]
mov byte ptr [ebx + 4], dl
mov ebx, dword ptr [esp + 020h]
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_7d2754
mov ebp, ecx
loc_7d27ea:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [ebx + 0D8h]
mov ecx, dword ptr [ebx + 8]
mov dword ptr [ebx + 0D4h], eax
mov eax, dword ptr [ebx + 0B8h]
add edx, ebp
or ch, 020h
or al, 020h
pop edi
pop esi
mov dword ptr [ebx + 0D8h], edx
mov dword ptr [ebx + 8], ecx
mov dword ptr [ebx + 0B8h], eax
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
