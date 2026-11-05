.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e9300:near
public sub_7e03f0
public loc_7e0400
public loc_7e0424
public loc_7e0436
public loc_7e047b
public loc_7e048b
public loc_7e048d
public loc_7e049b
public loc_7e04ab
public loc_7e04ad
public loc_7e04b7
public loc_7e04bb
public loc_7e04e8
public loc_7e04f0
public loc_7e0517
public loc_7e053e
public loc_7e0573
public loc_7e0588
.text segment byte public use32 'CODE'
sub_7e03f0:
push ecx
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
push esi
mov edx, dword ptr [ebx + 024h]
push edi
mov dword ptr [esp + 010h], edx
loc_7e0400:
mov eax, dword ptr [ebx + 064h]
mov ecx, dword ptr [ebx + 034h]
mov esi, dword ptr [ebx + 06Ch]
sub ecx, eax
sub ecx, esi
mov dword ptr [esp + 018h], ecx
jne short loc_7e0424
test eax, eax
jne short loc_7e0436
test esi, esi
jne short loc_7e0436
mov dword ptr [esp + 018h], edx
jmp near ptr loc_7e04b7
loc_7e0424:
cmp ecx, -1
jne short loc_7e0436
mov dword ptr [esp + 018h], 0FFFFFFFEh
jmp near ptr loc_7e04b7
loc_7e0436:
mov esi, dword ptr [ebx + 024h]
lea esi, [edx + esi*1 - 0106h]
cmp eax, esi
jb short loc_7e04bb
mov edi, dword ptr [ebx + 030h]
mov ecx, edx
mov eax, ecx
lea esi, [edi + edx*1]
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebx + 068h]
mov ecx, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx + 054h]
sub esi, edx
sub ecx, edx
mov dword ptr [ebx + 068h], esi
mov esi, dword ptr [ebx + 044h]
mov dword ptr [ebx + 064h], ecx
mov ecx, dword ptr [ebx + 03Ch]
sub eax, edx
mov dword ptr [ebx + 054h], eax
lea ecx, [ecx + esi*2]
loc_7e047b:
sub ecx, 2
xor eax, eax
mov ax, word ptr [ecx]
cmp eax, edx
jb short loc_7e048b
sub eax, edx
jmp short loc_7e048d
loc_7e048b:
xor eax, eax
loc_7e048d:
dec esi
mov word ptr [ecx], ax
jne short loc_7e047b
mov eax, dword ptr [ebx + 038h]
mov esi, edx
lea ecx, [eax + edx*2]
loc_7e049b:
sub ecx, 2
xor eax, eax
mov ax, word ptr [ecx]
cmp eax, edx
jb short loc_7e04ab
sub eax, edx
jmp short loc_7e04ad
loc_7e04ab:
xor eax, eax
loc_7e04ad:
dec esi
mov word ptr [ecx], ax
jne short loc_7e049b
add dword ptr [esp + 018h], edx
loc_7e04b7:
mov ecx, dword ptr [esp + 018h]
loc_7e04bb:
mov ebp, dword ptr [ebx]
mov eax, dword ptr [ebp + 4]
test eax, eax
je near ptr loc_7e0588
mov edi, dword ptr [ebx + 06Ch]
mov esi, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx + 030h]
add edi, esi
add edi, eax
mov eax, dword ptr [ebp + 4]
mov esi, eax
cmp esi, ecx
mov dword ptr [esp + 018h], esi
jbe short loc_7e04e8
mov dword ptr [esp + 018h], ecx
mov esi, ecx
loc_7e04e8:
test esi, esi
jne short loc_7e04f0
xor eax, eax
jmp short loc_7e053e
loc_7e04f0:
mov ecx, dword ptr [ebp + 01Ch]
sub eax, esi
mov dword ptr [ebp + 4], eax
mov eax, dword ptr [ecx + 018h]
test eax, eax
jne short loc_7e0517
mov edx, dword ptr [ebp]
mov eax, dword ptr [ebp + 030h]
push esi
push edx
push eax
call near ptr sub_7e9300
mov edx, dword ptr [esp + 01Ch]
add esp, 0Ch
mov dword ptr [ebp + 030h], eax
loc_7e0517:
mov ecx, esi
mov esi, dword ptr [ebp]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [esp + 018h]
and ecx, 3
rep movsb
mov esi, dword ptr [ebp]
mov ecx, dword ptr [ebp + 8]
add esi, eax
add ecx, eax
mov dword ptr [ebp], esi
mov dword ptr [ebp + 8], ecx
loc_7e053e:
mov ecx, dword ptr [ebx + 06Ch]
add ecx, eax
mov ebp, ecx
mov dword ptr [ebx + 06Ch], ecx
cmp ebp, 3
jb short loc_7e0573
mov ecx, dword ptr [ebx + 064h]
mov eax, dword ptr [ebx + 030h]
lea edi, [ecx + eax*1]
xor ecx, ecx
xor eax, eax
mov cl, byte ptr [edi]
mov esi, ecx
mov ecx, dword ptr [ebx + 050h]
mov dword ptr [ebx + 040h], esi
mov al, byte ptr [edi + 1]
shl esi, cl
xor esi, eax
mov eax, dword ptr [ebx + 04Ch]
and esi, eax
mov dword ptr [ebx + 040h], esi
loc_7e0573:
cmp ebp, 0106h
jae short loc_7e0588
mov ecx, dword ptr [ebx]
mov eax, dword ptr [ecx + 4]
test eax, eax
jne near ptr loc_7e0400
loc_7e0588:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h
.text ends
end
