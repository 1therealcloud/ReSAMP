.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicatePhysC:byte
extern aIncorrectPhysC:byte
extern aInvalidPhysAft:byte
extern aMissingIhdr_10:byte
extern sub_7d2100:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e4f60
public loc_7e4f88
public loc_7e4fb1
public loc_7e4fda
public loc_7e4ff7
public loc_7e5000
public loc_7e500d
public loc_7e5035
public loc_7e505e
public loc_7e507b
public loc_7e509b
public loc_7e50a0
public loc_7e50a2
public loc_7e50db
public loc_7e5112
public loc_7e5140
public loc_7e5167
public loc_7e5179
public loc_7e5185
public loc_7e519b
public loc_7e51b1
public loc_7e5233
.text segment byte public use32 'CODE'
sub_7e4f60:
sub esp, 0Ch
push ebx
push ebp
mov ebx, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7e500d
push offset aMissingIhdr_10
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e4f88:
mov edi, dword ptr [esp + 028h]
cmp edi, 9
je near ptr loc_7e5140
push offset aIncorrectPhysC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 028h], eax
jbe short loc_7e4fda
loc_7e4fb1:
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
mov eax, dword ptr [esp + 040h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e4fb1
loc_7e4fda:
test edi, edi
je short loc_7e4ff7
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
loc_7e4ff7:
push esi
call near ptr sub_7e1bf0
add esp, 4
loc_7e5000:
test eax, eax
je near ptr loc_7e5233
jmp near ptr loc_7e5167
loc_7e500d:
test al, 4
je near ptr loc_7e50db
push offset aInvalidPhysAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e505e
loc_7e5035:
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
ja short loc_7e5035
loc_7e505e:
test edi, edi
je short loc_7e507b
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
loc_7e507b:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e509b
and eax, 0300h
cmp eax, 0300h
jne short loc_7e50a2
jmp short loc_7e50a0
loc_7e509b:
test ah, 8
je short loc_7e50a2
loc_7e50a0:
xor edi, edi
loc_7e50a2:
lea ecx, [esp + 028h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e5233
lea edx, [esp + 028h]
push edx
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
jmp near ptr loc_7e5000
loc_7e50db:
test ebx, ebx
je near ptr loc_7e4f88
mov al, byte ptr [ebx + 8]
test al, al
jns near ptr loc_7e4f88
push offset aDuplicatePhysC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe near ptr loc_7e4fda
loc_7e5112:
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
ja short loc_7e5112
jmp near ptr loc_7e4fda
loc_7e5140:
lea edx, [esp + 010h]
push 9
push edx
push esi
call near ptr sub_7da850
lea eax, [esp + 01Ch]
push 9
push eax
push esi
call near ptr sub_7d2e30
push esi
call near ptr sub_7e1bf0
add esp, 01Ch
test eax, eax
je short loc_7e51b1
loc_7e5167:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e5179
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e5185
loc_7e5179:
test al, al
jne short loc_7e519b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e519b
loc_7e5185:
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
loc_7e519b:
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
loc_7e51b1:
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 015h]
and edx, 0FFh
and ecx, 0FFh
and eax, 0FFh
shl edx, 8
push ecx
mov ecx, dword ptr [esp + 01Ah]
add edx, eax
mov eax, dword ptr [esp + 01Bh]
shl edx, 8
and ecx, 0FFh
and eax, 0FFh
add edx, ecx
mov ecx, dword ptr [esp + 014h]
shl edx, 8
add edx, eax
mov eax, dword ptr [esp + 016h]
push edx
mov edx, dword ptr [esp + 019h]
and ecx, 0FFh
and edx, 0FFh
shl ecx, 8
add ecx, edx
mov edx, dword ptr [esp + 01Bh]
shl ecx, 8
and eax, 0FFh
and edx, 0FFh
add ecx, eax
shl ecx, 8
add ecx, edx
push ecx
push ebx
push esi
call near ptr sub_7d2100
add esp, 014h
loc_7e5233:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
