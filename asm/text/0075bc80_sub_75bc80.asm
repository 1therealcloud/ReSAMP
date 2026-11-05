.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d6390:byte
public sub_75bc80
public loc_75bc91
public loc_75bcb8
public loc_75bccc
public loc_75bcd6
public loc_75bce6
public loc_75bce8
public loc_75bcec
public loc_75bcfa
public loc_75bd0c
public loc_75bd16
public loc_75bd26
public loc_75bd28
public loc_75bd34
public loc_75bd54
.text segment byte public use32 'CODE'
sub_75bc80:
sub esp, 8
push ebx
push ebp
xor ebp, ebp
push esi
push edi
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 014h], ebp
loc_75bc91:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr ds:[unk_8d6390]
mov ecx, dword ptr [eax + 0Ch]
mov ebx, dword ptr [ecx + ebp*4]
cmp edx, dword ptr [ebx + 030h]
je near ptr loc_75bd54
mov edi, dword ptr [ebx + 018h]
xor esi, esi
xor ecx, ecx
test edi, edi
jbe short loc_75bce8
lea edx, [ebx + 01Ch]
loc_75bcb8:
mov eax, dword ptr [edx]
cmp dword ptr [eax + 01Ch], 0
je short loc_75bccc
cmp dword ptr [eax + 010h], 0
je short loc_75bccc
cmp dword ptr [eax + 014h], 0
jne short loc_75bcd6
loc_75bccc:
inc ecx
add edx, 4
cmp ecx, edi
jb short loc_75bcb8
jmp short loc_75bce8
loc_75bcd6:
mov ecx, dword ptr [ebx + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp ebx, eax
jne short loc_75bce6
mov esi, dword ptr [ecx + 014h]
jmp short loc_75bce8
loc_75bce6:
mov esi, eax
loc_75bce8:
test esi, esi
je short loc_75bd34
loc_75bcec:
mov edi, dword ptr [esi + 018h]
xor ebp, ebp
xor ecx, ecx
test edi, edi
jbe short loc_75bd28
lea edx, [esi + 01Ch]
loc_75bcfa:
mov eax, dword ptr [edx]
cmp dword ptr [eax + 01Ch], 0
je short loc_75bd0c
cmp ebx, dword ptr [eax + 010h]
je short loc_75bd0c
cmp ebx, dword ptr [eax + 014h]
jne short loc_75bd16
loc_75bd0c:
inc ecx
add edx, 4
cmp ecx, edi
jb short loc_75bcfa
jmp short loc_75bd28
loc_75bd16:
mov ecx, dword ptr [esi + ecx*4 + 01Ch]
mov eax, dword ptr [ecx + 010h]
cmp esi, eax
jne short loc_75bd26
mov ebp, dword ptr [ecx + 014h]
jmp short loc_75bd28
loc_75bd26:
mov ebp, eax
loc_75bd28:
mov ebx, esi
mov esi, ebp
test ebp, ebp
jne short loc_75bcec
mov ebp, dword ptr [esp + 014h]
loc_75bd34:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr ds:[unk_8d6390]
mov ecx, dword ptr [eax + 0Ch]
push ecx
push edx
push ebx
call dword ptr [eax + 8]
mov ecx, dword ptr [esp + 01Ch]
add esp, 0Ch
add ecx, eax
mov dword ptr [esp + 010h], ecx
loc_75bd54:
mov eax, dword ptr [esp + 01Ch]
inc ebp
mov dword ptr [esp + 014h], ebp
cmp ebp, dword ptr [eax]
jbe near ptr loc_75bc91
mov eax, dword ptr ds:[unk_8d6390]
pop edi
inc eax
pop esi
mov dword ptr ds:[unk_8d6390], eax
mov eax, dword ptr [esp + 8]
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
