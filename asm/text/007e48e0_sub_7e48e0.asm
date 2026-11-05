.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateBkgdC:byte
extern aIncorrectBkg_0:byte
extern aIncorrectBkgdC:byte
extern aInvalidBkgdAft:byte
extern aMissingIhdrB_8:byte
extern aMissingPlteB_2:byte
extern sub_7d1830:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e1bf0:near
public sub_7e48e0
public loc_7e4904
public loc_7e491c
public loc_7e4944
public loc_7e4972
public loc_7e49a3
public loc_7e49d1
public loc_7e4a07
public loc_7e4a32
public loc_7e4a3b
public loc_7e4a5f
public loc_7e4a88
public loc_7e4aa5
public loc_7e4ab8
public loc_7e4add
public loc_7e4aef
public loc_7e4afb
public loc_7e4b11
public loc_7e4b27
public loc_7e4b68
public loc_7e4b9d
public loc_7e4bd3
public loc_7e4c19
public loc_7e4c2a
.text segment byte public use32 'CODE'
sub_7e48e0:
sub esp, 8
push ebx
push ebp
mov ebp, dword ptr [esp + 018h]
push esi
mov esi, dword ptr [esp + 018h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne short loc_7e491c
push offset aMissingIhdrB_8
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e4904:
mov al, byte ptr [esi + 0126h]
cmp al, 3
jne near ptr loc_7e4a32
mov ebx, 1
jmp near ptr loc_7e4a3b
loc_7e491c:
test al, 4
je short loc_7e4972
push offset aInvalidBkgdAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 01Ch], eax
jbe near ptr loc_7e4a88
loc_7e4944:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 034h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4944
jmp near ptr loc_7e4a88
loc_7e4972:
cmp byte ptr [esi + 0126h], 3
jne short loc_7e49d1
test al, 2
jne short loc_7e49d1
push offset aMissingPlteB_2
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 01Ch], eax
jbe near ptr loc_7e4a88
loc_7e49a3:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 034h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e49a3
jmp near ptr loc_7e4a88
loc_7e49d1:
test ebp, ebp
je near ptr loc_7e4904
test byte ptr [ebp + 8], 020h
je near ptr loc_7e4904
push offset aDuplicateBkgdC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 02Ch]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 01Ch], eax
jbe near ptr loc_7e4a88
loc_7e4a07:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 034h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4a07
jmp short loc_7e4a88
loc_7e4a32:
and eax, 2
or al, 1
add eax, eax
mov ebx, eax
loc_7e4a3b:
mov edi, dword ptr [esp + 024h]
cmp edi, ebx
je short loc_7e4ab8
push offset aIncorrectBkgdC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 024h], eax
jbe short loc_7e4a88
loc_7e4a5f:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 03Ch]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4a5f
loc_7e4a88:
test edi, edi
je short loc_7e4aa5
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e4aa5:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e4c2a
jmp short loc_7e4add
loc_7e4ab8:
lea eax, [esp + 010h]
push ebx
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 01Ch]
push ebx
push ecx
push esi
call near ptr sub_7d2e30
push esi
call near ptr sub_7e1bf0
add esp, 01Ch
test eax, eax
je short loc_7e4b27
loc_7e4add:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e4aef
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e4afb
loc_7e4aef:
test al, al
jne short loc_7e4b11
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e4b11
loc_7e4afb:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e4b11:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e4b27:
mov al, byte ptr [esi + 0126h]
cmp al, 3
jne short loc_7e4b9d
mov eax, dword ptr [esp + 010h]
mov byte ptr [esi + 0138h], al
mov cx, word ptr [ebp + 014h]
test cx, cx
je near ptr loc_7e4c19
xor dx, dx
mov dl, al
cmp dx, cx
jbe short loc_7e4b68
push offset aIncorrectBkg_0
push esi
call near ptr sub_7d3510
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7e4b68:
mov ecx, dword ptr [esi + 0114h]
and eax, 0FFh
lea eax, [eax + eax*2]
add eax, ecx
movzx dx, byte ptr [eax]
mov word ptr [esi + 013Ah], dx
movzx cx, byte ptr [eax + 1]
mov word ptr [esi + 013Ch], cx
movzx dx, byte ptr [eax + 2]
mov word ptr [esi + 013Eh], dx
jmp short loc_7e4c19
loc_7e4b9d:
xor cx, cx
test al, 2
mov eax, dword ptr [esp + 010h]
mov cl, al
jne short loc_7e4bd3
shl ecx, 8
xor dx, dx
mov dl, ah
lea eax, [ecx + edx*1]
mov word ptr [esi + 0140h], ax
mov word ptr [esi + 013Eh], ax
mov word ptr [esi + 013Ch], ax
mov word ptr [esi + 013Ah], ax
jmp short loc_7e4c19
loc_7e4bd3:
xor dx, dx
shl ecx, 8
mov dl, ah
mov eax, dword ptr [esp + 012h]
add ecx, edx
xor dx, dx
mov word ptr [esi + 013Ah], cx
xor cx, cx
mov cl, al
mov dl, ah
mov ax, word ptr [esp + 014h]
shl ecx, 8
add ecx, edx
xor dx, dx
mov word ptr [esi + 013Ch], cx
xor cx, cx
mov cl, al
mov dl, ah
shl ecx, 8
add ecx, edx
mov word ptr [esi + 013Eh], cx
loc_7e4c19:
lea eax, [esi + 0138h]
push eax
push ebp
push esi
call near ptr sub_7d1830
add esp, 0Ch
loc_7e4c2a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
