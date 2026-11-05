.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aIdat:byte
extern aZlibError:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7df8b0:near
extern sub_7dfa90:near
extern unk_88318c:byte
extern unk_8831a8:byte
extern unk_8831c4:byte
extern unk_8831e0:byte
public sub_7dd7b0
public loc_7dd808
public loc_7dd87e
public loc_7dd8c9
public loc_7dd8d0
public loc_7dd967
public loc_7dd9c1
public loc_7dd9df
public loc_7dd9f2
public loc_7dda78
public loc_7ddab5
public loc_7ddac2
.text segment byte public use32 'CODE'
sub_7dd7b0:
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edx, dword ptr [esi + 0E4h]
mov ecx, dword ptr [esi + 0D0h]
inc edx
mov eax, edx
mov dword ptr [esi + 0E4h], edx
cmp eax, ecx
jb near ptr loc_7ddac2
mov al, byte ptr [esi + 0123h]
test al, al
je near ptr loc_7dd8c9
mov al, byte ptr [esi + 070h]
mov dword ptr [esi + 0E4h], 0
test al, 2
je short loc_7dd808
mov al, byte ptr [esi + 0124h]
inc al
mov byte ptr [esi + 0124h], al
mov bl, al
jmp short loc_7dd87e
loc_7dd808:
mov cl, byte ptr [esi + 0124h]
inc cl
mov bl, cl
mov byte ptr [esi + 0124h], cl
cmp bl, 7
jae near ptr loc_7dd8c9
mov eax, dword ptr [esi + 0C8h]
mov ecx, ebx
and ecx, 0FFh
shl ecx, 2
mov edx, dword ptr [ecx + unk_88318c]
mov edi, dword ptr [ecx + unk_8831a8]
sub eax, edx
xor edx, edx
lea eax, [eax + edi*1 - 1]
div edi
mov edx, dword ptr [esi + 0CCh]
mov dword ptr [esi + 0D4h], eax
mov eax, dword ptr [ecx + unk_8831c4]
mov edi, dword ptr [ecx + unk_8831e0]
sub edx, eax
mov ecx, dword ptr [esi + 0D4h]
lea eax, [edx + edi*1 - 1]
xor edx, edx
div edi
test ecx, ecx
mov dword ptr [esi + 0D0h], eax
je short loc_7dd808
test eax, eax
je short loc_7dd808
loc_7dd87e:
cmp bl, 7
jae short loc_7dd8c9
mov edi, dword ptr [esi + 0E8h]
test edi, edi
je near ptr loc_7ddac2
xor ecx, ecx
xor eax, eax
mov cl, byte ptr [esi + 012Bh]
mov al, byte ptr [esi + 0128h]
imul ecx, eax
imul ecx, dword ptr [esi + 0C8h]
add ecx, 7
xor eax, eax
shr ecx, 3
inc ecx
mov edx, ecx
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_7dd8c9:
lea eax, [esi + 074h]
mov dword ptr [esp + 010h], eax
loc_7dd8d0:
mov ecx, dword ptr [esp + 010h]
push 4
push ecx
call near ptr sub_7dfa90
add esp, 8
test eax, eax
jne near ptr loc_7dd9c1
mov eax, dword ptr [esi + 084h]
test eax, eax
jne short loc_7dd8d0
mov ebx, dword ptr [esi + 0B0h]
mov edi, dword ptr [esi + 0ACh]
mov edx, ebx
mov eax, ebx
shr edx, 018h
mov byte ptr [esp + 018h], dl
mov ecx, ebx
lea edx, [esp + 018h]
push 4
shr eax, 010h
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 025h], al
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], bl
call near ptr sub_7d2be0
push 4
push offset aIdat
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aIdat
push esi
call near ptr sub_7d2e30
add esp, 028h
test edi, edi
je short loc_7dd967
test ebx, ebx
jbe short loc_7dd967
push ebx
push edi
push esi
call near ptr sub_7d2e30
push ebx
push edi
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dd967:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 010h], cl
mov byte ptr [esp + 011h], dl
mov ecx, eax
lea edx, [esp + 010h]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 01Ah], cl
mov byte ptr [esp + 01Bh], al
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 068h]
mov ecx, dword ptr [esi + 0B0h]
add esp, 0Ch
or al, 4
mov dword ptr [esi + 068h], eax
mov eax, dword ptr [esi + 0ACh]
mov dword ptr [esi + 080h], eax
mov dword ptr [esi + 084h], ecx
jmp near ptr loc_7dd8d0
loc_7dd9c1:
cmp eax, 1
je short loc_7dd9f2
mov eax, dword ptr [esi + 08Ch]
test eax, eax
je short loc_7dd9df
push eax
push esi
call near ptr sub_7d34f0
add esp, 8
jmp near ptr loc_7dd8d0
loc_7dd9df:
push offset aZlibError
push esi
call near ptr sub_7d34f0
add esp, 8
jmp near ptr loc_7dd8d0
loc_7dd9f2:
mov eax, dword ptr [esi + 084h]
mov ebx, dword ptr [esi + 0B0h]
cmp eax, ebx
jae near ptr loc_7ddab5
sub ebx, eax
mov edi, dword ptr [esi + 0ACh]
mov edx, ebx
mov eax, ebx
shr edx, 018h
mov byte ptr [esp + 018h], dl
mov ecx, ebx
lea edx, [esp + 018h]
push 4
shr eax, 010h
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 025h], al
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], bl
call near ptr sub_7d2be0
push 4
push offset aIdat
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aIdat
push esi
call near ptr sub_7d2e30
add esp, 028h
test edi, edi
je short loc_7dda78
test ebx, ebx
jbe short loc_7dda78
push ebx
push edi
push esi
call near ptr sub_7d2e30
push ebx
push edi
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7dda78:
mov eax, dword ptr [esi + 0110h]
push 4
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 01Ch], cl
mov byte ptr [esp + 01Dh], dl
mov ecx, eax
lea edx, [esp + 01Ch]
shr ecx, 8
push edx
push esi
mov byte ptr [esp + 026h], cl
mov byte ptr [esp + 027h], al
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 068h]
add esp, 0Ch
or al, 4
mov dword ptr [esi + 068h], eax
loc_7ddab5:
mov eax, dword ptr [esp + 010h]
push eax
call near ptr sub_7df8b0
add esp, 4
loc_7ddac2:
pop edi
pop esi
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
