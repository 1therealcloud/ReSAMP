.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateHistC:byte
extern aIncorrectHistC:byte
extern aInvalidHistAft:byte
extern aMissingIhdrB_9:byte
extern aMissingPlteB_3:byte
extern sub_7d1cc0:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e4c40
public loc_7e4c71
public loc_7e4cae
public loc_7e4cd7
public loc_7e4cf4
public loc_7e4cfd
public loc_7e4d0a
public loc_7e4d35
public loc_7e4d5e
public loc_7e4d7b
public loc_7e4d9b
public loc_7e4da0
public loc_7e4da2
public loc_7e4ddb
public loc_7e4e06
public loc_7e4e34
public loc_7e4e6d
public loc_7e4e9b
public loc_7e4ea1
public loc_7e4edb
public loc_7e4ee8
public loc_7e4efa
public loc_7e4f06
public loc_7e4f1f
public loc_7e4f38
public loc_7e4f47
.text segment byte public use32 'CODE'
sub_7e4c40:
sub esp, 0204h
push ebx
push ebp
mov ebp, dword ptr [esp + 0214h]
push esi
mov esi, dword ptr [esp + 0214h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7e4d0a
push offset aMissingIhdrB_9
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e4c71:
mov edi, dword ptr [esp + 0220h]
mov eax, edi
cdq
sub eax, edx
xor edx, edx
mov dx, word ptr [esi + 0118h]
mov ebx, eax
sar ebx, 1
cmp ebx, edx
je near ptr loc_7e4e9b
push offset aIncorrectHistC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe short loc_7e4cd7
loc_7e4cae:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4cae
loc_7e4cd7:
test edi, edi
je short loc_7e4cf4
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
loc_7e4cf4:
push esi
call near ptr sub_7e1bf0
add esp, 4
loc_7e4cfd:
test eax, eax
je near ptr loc_7e4f47
jmp near ptr loc_7e4ee8
loc_7e4d0a:
test al, 4
je near ptr loc_7e4ddb
push offset aInvalidHistAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 0228h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe short loc_7e4d5e
loc_7e4d35:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4d35
loc_7e4d5e:
test edi, edi
je short loc_7e4d7b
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
loc_7e4d7b:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e4d9b
and eax, 0300h
cmp eax, 0300h
jne short loc_7e4da2
jmp short loc_7e4da0
loc_7e4d9b:
test ah, 8
je short loc_7e4da2
loc_7e4da0:
xor edi, edi
loc_7e4da2:
lea ecx, [esp + 010h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e4f47
lea edx, [esp + 010h]
push edx
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
jmp near ptr loc_7e4cfd
loc_7e4ddb:
test al, 2
jne short loc_7e4e34
push offset aMissingPlteB_3
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 0228h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe near ptr loc_7e4cd7
loc_7e4e06:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4e06
jmp near ptr loc_7e4cd7
loc_7e4e34:
test ebp, ebp
je near ptr loc_7e4c71
test byte ptr [ebp + 8], 040h
je near ptr loc_7e4c71
push offset aDuplicateHistC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 0228h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe near ptr loc_7e4cd7
loc_7e4e6d:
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
mov eax, dword ptr [esp + 028h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4e6d
jmp near ptr loc_7e4cd7
loc_7e4e9b:
xor edi, edi
test ebx, ebx
jle short loc_7e4edb
loc_7e4ea1:
lea eax, [esp + 010h]
push 2
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 01Ch]
push 2
push ecx
push esi
call near ptr sub_7d2e30
mov ax, word ptr [esp + 028h]
xor dx, dx
mov dl, al
add esp, 018h
movzx ax, ah
shl edx, 8
add edx, eax
mov word ptr [esp + edi*2 + 014h], dx
inc edi
cmp edi, ebx
jl short loc_7e4ea1
loc_7e4edb:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je short loc_7e4f38
loc_7e4ee8:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e4efa
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e4f06
loc_7e4efa:
test al, al
jne short loc_7e4f1f
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e4f1f
loc_7e4f06:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 0204h
ret
loc_7e4f1f:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 0204h
ret
loc_7e4f38:
lea ecx, [esp + 014h]
push ecx
push ebp
push esi
call near ptr sub_7d1cc0
add esp, 0Ch
loc_7e4f47:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0204h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
