.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aEmptyKeyword_0:byte
extern aSplt:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7dcab0:near
extern sub_7dec70:near
public sub_7db910
public loc_7db9d6
public loc_7db9f2
public loc_7dba06
public loc_7dba3c
public loc_7dba9a
public loc_7dbabd
public loc_7dbad4
public loc_7dbb1c
.text segment byte public use32 'CODE'
sub_7db910:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
xor eax, eax
push esi
push edi
mov dl, byte ptr [ebp + 4]
mov esi, dword ptr [ebp + 0Ch]
cmp dl, 8
mov edi, dword ptr [esp + 024h]
setne al
lea eax, [eax*4 + 6]
mov dword ptr [esp + 010h], eax
imul esi, eax
mov eax, dword ptr [ebp]
test eax, eax
je near ptr loc_7dbb1c
lea ecx, [esp + 024h]
push ecx
push eax
push edi
call near ptr sub_7dcab0
mov ebx, eax
add esp, 0Ch
test ebx, ebx
je near ptr loc_7dbb1c
lea eax, [ebx + esi*1 + 2]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 02Ch], dl
mov edx, eax
mov byte ptr [esp + 02Fh], al
lea eax, [esp + 02Ch]
shr ecx, 010h
shr edx, 8
push eax
push edi
mov byte ptr [esp + 035h], cl
mov byte ptr [esp + 036h], dl
call near ptr sub_7d2be0
push 4
push offset aSplt
push edi
call near ptr sub_7d2be0
push edi
call near ptr sub_7d2e10
push 4
push offset aSplt
push edi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 04Ch]
add esp, 028h
lea esi, [ebx + 1]
mov ebx, eax
test eax, eax
je short loc_7db9d6
test esi, esi
jbe short loc_7db9d6
push esi
push eax
push edi
call near ptr sub_7d2e30
push esi
push ebx
push edi
call near ptr sub_7d2be0
add esp, 018h
loc_7db9d6:
lea esi, [ebp + 4]
test esi, esi
je short loc_7db9f2
push 1
push esi
push edi
call near ptr sub_7d2e30
push 1
push esi
push edi
call near ptr sub_7d2be0
add esp, 018h
loc_7db9f2:
mov eax, dword ptr [ebp + 0Ch]
mov esi, dword ptr [ebp + 8]
lea ecx, [eax + eax*4]
lea edx, [esi + ecx*2]
cmp esi, edx
jae near ptr loc_7dbad4
loc_7dba06:
cmp byte ptr [ebp + 4], 8
jne short loc_7dba3c
mov al, byte ptr [esi]
mov byte ptr [esp + 014h], al
mov cl, byte ptr [esi + 2]
mov byte ptr [esp + 015h], cl
mov dl, byte ptr [esi + 4]
mov byte ptr [esp + 016h], dl
mov al, byte ptr [esi + 6]
mov byte ptr [esp + 017h], al
xor eax, eax
mov ax, word ptr [esi + 8]
mov ecx, eax
mov byte ptr [esp + 019h], al
shr ecx, 8
mov byte ptr [esp + 018h], cl
jmp short loc_7dba9a
loc_7dba3c:
xor eax, eax
mov ax, word ptr [esi]
mov edx, eax
mov byte ptr [esp + 015h], al
shr edx, 8
xor eax, eax
mov byte ptr [esp + 014h], dl
mov ax, word ptr [esi + 2]
mov ecx, eax
mov byte ptr [esp + 017h], al
shr ecx, 8
xor eax, eax
mov byte ptr [esp + 016h], cl
mov ax, word ptr [esi + 4]
mov edx, eax
mov byte ptr [esp + 019h], al
shr edx, 8
xor eax, eax
mov byte ptr [esp + 018h], dl
mov ax, word ptr [esi + 6]
mov ecx, eax
mov byte ptr [esp + 01Bh], al
shr ecx, 8
xor eax, eax
mov byte ptr [esp + 01Ah], cl
mov ax, word ptr [esi + 8]
mov edx, eax
mov byte ptr [esp + 01Dh], al
shr edx, 8
mov byte ptr [esp + 01Ch], dl
loc_7dba9a:
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
jbe short loc_7dbabd
lea eax, [esp + 014h]
push ebx
push eax
push edi
call near ptr sub_7d2e30
lea ecx, [esp + 020h]
push ebx
push ecx
push edi
call near ptr sub_7d2be0
add esp, 018h
loc_7dbabd:
mov eax, dword ptr [ebp + 0Ch]
add esi, 0Ah
lea edx, [eax + eax*4]
mov eax, dword ptr [ebp + 8]
lea ecx, [eax + edx*2]
cmp esi, ecx
jb near ptr loc_7dba06
loc_7dbad4:
mov eax, dword ptr [edi + 0110h]
push 4
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 02Ch], dl
mov edx, eax
mov byte ptr [esp + 02Fh], al
lea eax, [esp + 02Ch]
shr ecx, 010h
shr edx, 8
push eax
push edi
mov byte ptr [esp + 035h], cl
mov byte ptr [esp + 036h], dl
call near ptr sub_7d2be0
mov ecx, dword ptr [esp + 030h]
push ecx
push edi
call near ptr sub_7dec70
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7dbb1c:
push offset aEmptyKeyword_0
push edi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
