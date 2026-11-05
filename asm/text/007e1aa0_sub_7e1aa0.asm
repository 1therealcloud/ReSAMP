.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern sub_7d2e30:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
public sub_7e1aa0
public loc_7e1abd
public loc_7e1ae7
public loc_7e1b04
public loc_7e1b24
public loc_7e1b29
public loc_7e1b2b
public loc_7e1b9b
public loc_7e1ba7
public loc_7e1bc1
public loc_7e1bdb
.text segment byte public use32 'CODE'
sub_7e1aa0:
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 0B0h]
cmp edi, eax
mov dword ptr [esp + 018h], eax
jbe short loc_7e1ae7
push ebp
loc_7e1abd:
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
ja short loc_7e1abd
pop ebp
loc_7e1ae7:
test edi, edi
je short loc_7e1b04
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
loc_7e1b04:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e1b24
and eax, 0300h
cmp eax, 0300h
jne short loc_7e1b2b
jmp short loc_7e1b29
loc_7e1b24:
test ah, 8
je short loc_7e1b2b
loc_7e1b29:
xor edi, edi
loc_7e1b2b:
lea ecx, [esp + 0Ch]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e1bdb
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 0Dh]
mov ecx, dword ptr [esp + 0Eh]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 0Fh]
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
je short loc_7e1bdb
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e1b9b
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e1ba7
loc_7e1b9b:
test al, al
jne short loc_7e1bc1
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e1bc1
loc_7e1ba7:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_7e1bc1:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
mov eax, 1
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_7e1bdb:
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
