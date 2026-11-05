.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_88318c:byte
extern unk_8831a8:byte
public sub_7ddad0
public loc_7ddb2a
public loc_7ddb51
public loc_7ddb68
public loc_7ddb87
public loc_7ddbcb
public loc_7ddbce
public loc_7ddbe6
public loc_7ddc05
public loc_7ddc49
public loc_7ddc4c
public loc_7ddc61
public loc_7ddc7c
public loc_7ddcbe
public loc_7ddcbf
public loc_7ddcd2
public loc_7ddcde
public loc_7ddd0d
.text segment byte public use32 'CODE'
sub_7ddad0:
push ecx
mov eax, dword ptr [esp + 010h]
cmp eax, 6
jge near ptr loc_7ddd0d
push ebx
mov ebx, dword ptr [esp + 0Ch]
xor ecx, ecx
push ebp
mov cl, byte ptr [ebx + 0Bh]
lea ebp, [eax*4]
mov edx, ecx
push esi
mov eax, dword ptr [ebp + unk_88318c]
push edi
mov edi, dword ptr [esp + 01Ch]
dec edx
je near ptr loc_7ddc61
dec edx
je near ptr loc_7ddbe6
sub edx, 2
je short loc_7ddb68
mov edx, dword ptr [ebx]
mov dword ptr [esp + 018h], edi
shr ecx, 3
cmp eax, edx
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 020h], ecx
jae near ptr loc_7ddcde
loc_7ddb2a:
mov esi, eax
imul esi, ecx
add esi, dword ptr [esp + 01Ch]
cmp edi, esi
je short loc_7ddb51
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [esp + 010h]
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 018h]
loc_7ddb51:
mov esi, dword ptr [ebp + unk_8831a8]
add edi, ecx
add eax, esi
mov dword ptr [esp + 018h], edi
cmp eax, edx
jb short loc_7ddb2a
jmp near ptr loc_7ddcde
loc_7ddb68:
mov ecx, dword ptr [ebx]
mov dword ptr [esp + 020h], edi
cmp eax, ecx
mov dword ptr [esp + 010h], ecx
mov esi, 4
mov dword ptr [esp + 01Ch], 0
jae near ptr loc_7ddcde
loc_7ddb87:
mov dl, al
mov cl, 4
and dl, 1
xor ebx, ebx
shl dl, 2
sub cl, dl
mov edx, eax
shr edx, 1
mov bl, byte ptr [edx + edi*1]
shr ebx, cl
mov ecx, esi
and ebx, 0Fh
shl ebx, cl
mov ecx, dword ptr [esp + 01Ch]
or ecx, ebx
test esi, esi
mov dword ptr [esp + 01Ch], ecx
jne short loc_7ddbcb
mov edx, dword ptr [esp + 020h]
mov esi, 4
mov byte ptr [edx], cl
inc edx
xor ecx, ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 01Ch], ecx
jmp short loc_7ddbce
loc_7ddbcb:
sub esi, 4
loc_7ddbce:
mov ebx, dword ptr [ebp + unk_8831a8]
mov edx, dword ptr [esp + 010h]
add eax, ebx
cmp eax, edx
jb short loc_7ddb87
cmp esi, 4
jmp near ptr loc_7ddcd2
loc_7ddbe6:
mov ecx, dword ptr [ebx]
mov dword ptr [esp + 020h], edi
cmp eax, ecx
mov dword ptr [esp + 010h], ecx
mov esi, 6
mov dword ptr [esp + 01Ch], 0
jae near ptr loc_7ddcde
loc_7ddc05:
mov dl, al
mov cl, 6
and dl, 3
xor ebx, ebx
add dl, dl
sub cl, dl
mov edx, eax
shr edx, 2
mov bl, byte ptr [edx + edi*1]
shr ebx, cl
mov ecx, esi
and ebx, 3
shl ebx, cl
mov ecx, dword ptr [esp + 01Ch]
or ecx, ebx
test esi, esi
mov dword ptr [esp + 01Ch], ecx
jne short loc_7ddc49
mov edx, dword ptr [esp + 020h]
mov esi, 6
mov byte ptr [edx], cl
inc edx
xor ecx, ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 01Ch], ecx
jmp short loc_7ddc4c
loc_7ddc49:
sub esi, 2
loc_7ddc4c:
mov ebx, dword ptr [ebp + unk_8831a8]
mov edx, dword ptr [esp + 010h]
add eax, ebx
cmp eax, edx
jb short loc_7ddc05
cmp esi, 6
jmp short loc_7ddcd2
loc_7ddc61:
mov ecx, dword ptr [ebx]
mov dword ptr [esp + 020h], edi
cmp eax, ecx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 01Ch], 0
mov esi, 7
jae short loc_7ddcde
loc_7ddc7c:
mov dl, al
mov cl, 7
and dl, 7
xor ebx, ebx
sub cl, dl
mov edx, eax
shr edx, 3
mov bl, byte ptr [edx + edi*1]
shr ebx, cl
mov ecx, esi
and ebx, 1
shl ebx, cl
mov ecx, dword ptr [esp + 01Ch]
or ecx, ebx
test esi, esi
mov dword ptr [esp + 01Ch], ecx
jne short loc_7ddcbe
mov edx, dword ptr [esp + 020h]
mov esi, 7
mov byte ptr [edx], cl
inc edx
xor ecx, ecx
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 01Ch], ecx
jmp short loc_7ddcbf
loc_7ddcbe:
dec esi
loc_7ddcbf:
mov ebx, dword ptr [ebp + unk_8831a8]
mov edx, dword ptr [esp + 010h]
add eax, ebx
cmp eax, edx
jb short loc_7ddc7c
cmp esi, 7
loc_7ddcd2:
mov ebx, dword ptr [esp + 018h]
je short loc_7ddcde
mov eax, dword ptr [esp + 020h]
mov byte ptr [eax], cl
loc_7ddcde:
mov edx, dword ptr [ebx]
mov esi, dword ptr [ebp + unk_88318c]
mov ecx, dword ptr [ebp + unk_8831a8]
sub edx, esi
pop edi
pop esi
lea eax, [edx + ecx*1 - 1]
xor edx, edx
div ecx
xor ecx, ecx
pop ebp
mov cl, byte ptr [ebx + 0Bh]
imul ecx, eax
add ecx, 7
mov dword ptr [ebx], eax
shr ecx, 3
mov dword ptr [ebx + 4], ecx
pop ebx
loc_7ddd0d:
pop ecx
ret
db 090h
.text ends
end
