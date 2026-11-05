.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateSbitC:byte
extern aIncorrectSbitC:byte
extern aInvalidSbitAft:byte
extern aMissingIhdrB_2:byte
extern aOutOfPlaceSbit:byte
extern sub_7d21c0:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e2b20
public loc_7e2b55
public loc_7e2b58
public loc_7e2b6f
public loc_7e2b97
public loc_7e2bc0
public loc_7e2bdd
public loc_7e2bfd
public loc_7e2c02
public loc_7e2c04
public loc_7e2c6b
public loc_7e2c7f
public loc_7e2cb1
public loc_7e2cda
public loc_7e2cf7
public loc_7e2d19
public loc_7e2d21
public loc_7e2d23
public loc_7e2d64
public loc_7e2d6e
public loc_7e2d92
public loc_7e2dbb
public loc_7e2dd8
public loc_7e2deb
public loc_7e2e10
public loc_7e2e22
public loc_7e2e2e
public loc_7e2e44
public loc_7e2e5a
public loc_7e2ea0
public loc_7e2ecd
.text segment byte public use32 'CODE'
sub_7e2b20:
sub esp, 0Ch
push ebx
push ebp
mov ebx, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov byte ptr [esp + 013h], 0
mov byte ptr [esp + 012h], 0
mov eax, dword ptr [esi + 068h]
mov byte ptr [esp + 011h], 0
test al, 1
mov byte ptr [esp + 010h], 0
jne short loc_7e2b6f
push offset aMissingIhdrB_2
push esi
call near ptr sub_7d34f0
loc_7e2b55:
add esp, 8
loc_7e2b58:
cmp byte ptr [esi + 0126h], 3
jne near ptr loc_7e2d64
mov ebp, 3
jmp near ptr loc_7e2d6e
loc_7e2b6f:
test al, 4
je near ptr loc_7e2c6b
push offset aInvalidSbitAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e2bc0
loc_7e2b97:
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
mov eax, dword ptr [esp + 038h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2b97
loc_7e2bc0:
test edi, edi
je short loc_7e2bdd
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
loc_7e2bdd:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e2bfd
and eax, 0300h
cmp eax, 0300h
jne short loc_7e2c04
jmp short loc_7e2c02
loc_7e2bfd:
test ah, 8
je short loc_7e2c04
loc_7e2c02:
xor edi, edi
loc_7e2c04:
lea ecx, [esp + 014h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e2ecd
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 015h]
mov ecx, dword ptr [esp + 016h]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 017h]
shl edx, 8
and ecx, 0FFh
and eax, 0FFh
add edx, ecx
shl edx, 8
add edx, eax
xor eax, eax
cmp edx, edi
setne al
test eax, eax
je near ptr loc_7e2ecd
jmp near ptr loc_7e2e10
loc_7e2c6b:
test al, 2
je short loc_7e2c7f
push offset aOutOfPlaceSbit
push esi
call near ptr sub_7d3510
jmp near ptr loc_7e2b55
loc_7e2c7f:
test ebx, ebx
je near ptr loc_7e2b58
test byte ptr [ebx + 8], 2
je near ptr loc_7e2b58
push offset aDuplicateSbitC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e2cda
loc_7e2cb1:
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
mov eax, dword ptr [esp + 038h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2cb1
loc_7e2cda:
test edi, edi
je short loc_7e2cf7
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
loc_7e2cf7:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e2d19
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e2d23
jmp short loc_7e2d21
loc_7e2d19:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e2d23
loc_7e2d21:
xor edi, edi
loc_7e2d23:
lea edx, [esp + 028h]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e2ecd
lea eax, [esp + 028h]
push eax
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
test eax, eax
je near ptr loc_7e2ecd
jmp near ptr loc_7e2e10
loc_7e2d64:
xor edx, edx
mov dl, byte ptr [esi + 012Ah]
mov ebp, edx
loc_7e2d6e:
mov edi, dword ptr [esp + 028h]
cmp edi, ebp
je short loc_7e2deb
push offset aIncorrectSbitC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 028h], eax
jbe short loc_7e2dbb
loc_7e2d92:
mov ebp, dword ptr [esi + 0B0h]
mov ebx, dword ptr [esi + 0ACh]
push ebp
push ebx
push esi
call near ptr sub_7da850
push ebp
push ebx
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 040h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2d92
loc_7e2dbb:
test edi, edi
je short loc_7e2dd8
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
loc_7e2dd8:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e2ecd
jmp short loc_7e2e10
loc_7e2deb:
lea eax, [esp + 010h]
push ebp
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 01Ch]
push ebp
push ecx
push esi
call near ptr sub_7d2e30
push esi
call near ptr sub_7e1bf0
add esp, 01Ch
test eax, eax
je short loc_7e2e5a
loc_7e2e10:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e2e22
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e2e2e
loc_7e2e22:
test al, al
jne short loc_7e2e44
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e2e44
loc_7e2e2e:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7e2e44:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7e2e5a:
test byte ptr [esi + 0126h], 2
lea eax, [esi + 017Ch]
je short loc_7e2ea0
mov dl, byte ptr [esp + 010h]
mov cl, byte ptr [esp + 011h]
mov byte ptr [eax], dl
mov dl, byte ptr [esp + 012h]
mov byte ptr [esi + 017Dh], cl
mov cl, byte ptr [esp + 013h]
push eax
push ebx
push esi
mov byte ptr [esi + 017Eh], dl
mov byte ptr [esi + 0180h], cl
call near ptr sub_7d21c0
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
loc_7e2ea0:
mov cl, byte ptr [esp + 010h]
mov dl, byte ptr [esp + 011h]
push eax
push ebx
push esi
mov byte ptr [esi + 017Fh], cl
mov byte ptr [eax], cl
mov byte ptr [esi + 017Dh], cl
mov byte ptr [esi + 017Eh], cl
mov byte ptr [esi + 0180h], dl
call near ptr sub_7d21c0
add esp, 0Ch
loc_7e2ecd:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
