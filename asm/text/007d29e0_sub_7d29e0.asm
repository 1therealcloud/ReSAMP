.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7d29e0
public loc_7d2a06
public loc_7d2a13
public loc_7d2a27
public loc_7d2a32
public loc_7d2aa3
public loc_7d2ace
public loc_7d2ad6
public loc_7d2af8
.text segment byte public use32 'CODE'
sub_7d29e0:
push ecx
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
jne short loc_7d2a32
mov ecx, dword ptr [esp + 010h]
cmp ecx, 3
je short loc_7d2a06
cmp ecx, 2
je short loc_7d2a06
mov eax, dword ptr [esp + 0Ch]
add eax, 06Ch
mov edx, dword ptr [eax]
and dh, 07Fh
jmp short loc_7d2a13
loc_7d2a06:
mov edx, dword ptr [esp + 0Ch]
lea eax, [edx + 06Ch]
mov edx, dword ptr [edx + 06Ch]
or dh, 080h
loc_7d2a13:
cmp ecx, 3
mov dword ptr [eax], edx
mov ecx, edx
jne short loc_7d2a27
or ecx, 010000h
pop edi
mov dword ptr [eax], ecx
pop ecx
ret
loc_7d2a27:
and ecx, 0FFFEFFFFh
pop edi
mov dword ptr [eax], ecx
pop ecx
ret
loc_7d2a32:
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_7d2af8
push ebx
mov ebx, dword ptr [esp + 010h]
push ebp
push esi
mov ebp, dword ptr [ebx + 01D0h]
lea eax, [edi + ebp*1]
mov dword ptr [esp + 010h], eax
lea eax, [eax + eax*4]
push eax
push ebx
call near ptr sub_7debd0
mov esi, dword ptr [ebx + 01D4h]
add esp, 8
test esi, esi
mov dword ptr [esp + 018h], eax
je short loc_7d2aa3
lea ecx, [ebp + ebp*4]
mov edi, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 01D4h]
push eax
push ebx
call near ptr sub_7dec70
mov eax, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
mov dword ptr [ebx + 01D4h], 0
loc_7d2aa3:
mov esi, dword ptr [esp + 020h]
lea ecx, [eax + ebp*4]
add ebp, ecx
lea ecx, [edi + edi*4]
mov edx, ecx
mov edi, ebp
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [esp + 024h]
lea ecx, [ebp + 4]
test esi, esi
jle short loc_7d2ad6
mov dl, byte ptr [esp + 01Ch]
loc_7d2ace:
mov byte ptr [ecx], dl
add ecx, 5
dec esi
jne short loc_7d2ace
loc_7d2ad6:
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ebx + 01D4h], eax
mov eax, dword ptr [ebx + 01C4h]
pop esi
or ah, 4
mov dword ptr [ebx + 01D0h], ecx
mov dword ptr [ebx + 01C4h], eax
pop ebp
pop ebx
loc_7d2af8:
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
