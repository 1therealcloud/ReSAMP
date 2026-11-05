.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateOffsC:byte
extern aIncorrectOffsC:byte
extern aInvalidOffsAft:byte
extern aMissingIhdr_11:byte
extern sub_7d1f30:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e19f0:near
extern sub_7e1bf0:near
public sub_7e5240
public loc_7e5268
public loc_7e5291
public loc_7e52ba
public loc_7e52d7
public loc_7e52e0
public loc_7e52ed
public loc_7e5315
public loc_7e533e
public loc_7e535b
public loc_7e537b
public loc_7e5380
public loc_7e5382
public loc_7e53bb
public loc_7e53f3
public loc_7e5421
public loc_7e5448
public loc_7e545a
public loc_7e5466
public loc_7e547c
public loc_7e5492
public loc_7e5514
.text segment byte public use32 'CODE'
sub_7e5240:
sub esp, 0Ch
push ebx
push ebp
mov ebx, dword ptr [esp + 01Ch]
push esi
mov esi, dword ptr [esp + 01Ch]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7e52ed
push offset aMissingIhdr_11
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e5268:
mov edi, dword ptr [esp + 028h]
cmp edi, 9
je near ptr loc_7e5421
push offset aIncorrectOffsC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 028h], eax
jbe short loc_7e52ba
loc_7e5291:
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
ja short loc_7e5291
loc_7e52ba:
test edi, edi
je short loc_7e52d7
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
loc_7e52d7:
push esi
call near ptr sub_7e1bf0
add esp, 4
loc_7e52e0:
test eax, eax
je near ptr loc_7e5514
jmp near ptr loc_7e5448
loc_7e52ed:
test al, 4
je near ptr loc_7e53bb
push offset aInvalidOffsAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe short loc_7e533e
loc_7e5315:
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
ja short loc_7e5315
loc_7e533e:
test edi, edi
je short loc_7e535b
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
loc_7e535b:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
je short loc_7e537b
and eax, 0300h
cmp eax, 0300h
jne short loc_7e5382
jmp short loc_7e5380
loc_7e537b:
test ah, 8
je short loc_7e5382
loc_7e5380:
xor edi, edi
loc_7e5382:
lea ecx, [esp + 028h]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e5514
lea edx, [esp + 028h]
push edx
call near ptr sub_7e19f0
mov edx, dword ptr [esi + 0110h]
add esp, 4
xor ecx, ecx
cmp eax, edx
setne cl
mov eax, ecx
jmp near ptr loc_7e52e0
loc_7e53bb:
test ebx, ebx
je near ptr loc_7e5268
mov eax, dword ptr [ebx + 8]
test ah, 1
je near ptr loc_7e5268
push offset aDuplicateOffsC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 030h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 020h], eax
jbe near ptr loc_7e52ba
loc_7e53f3:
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
ja short loc_7e53f3
jmp near ptr loc_7e52ba
loc_7e5421:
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
je short loc_7e5492
loc_7e5448:
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e545a
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e5466
loc_7e545a:
test al, al
jne short loc_7e547c
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e547c
loc_7e5466:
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
loc_7e547c:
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
loc_7e5492:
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
call near ptr sub_7d1f30
add esp, 014h
loc_7e5514:
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h
.text ends
end
