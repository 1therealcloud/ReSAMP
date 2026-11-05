.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateTrnsC:byte
extern aIncorrectTrnsC:byte
extern aInvalidTrnsAft:byte
extern aMissingIhdrB_7:byte
extern aMissingPlteB_1:byte
extern aTrnsChunkNotAl:byte
extern aZeroLengthTrns:byte
extern sub_7d2630:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e1aa0:near
extern sub_7e1bf0:near
public sub_7e4500
public loc_7e4532
public loc_7e4565
public loc_7e4590
public loc_7e45be
public loc_7e45f7
public loc_7e4625
public loc_7e4652
public loc_7e4680
public loc_7e469d
public loc_7e46c4
public loc_7e46f8
public loc_7e4721
public loc_7e473e
public loc_7e4747
public loc_7e4761
public loc_7e476d
public loc_7e4786
public loc_7e479f
public loc_7e480b
public loc_7e483f
public loc_7e4874
public loc_7e487b
public loc_7e48b5
public loc_7e48d1
.text segment byte public use32 'CODE'
sub_7e4500:
sub esp, 010Ch
push ebx
push ebp
mov ebp, dword ptr [esp + 011Ch]
push esi
mov esi, dword ptr [esp + 011Ch]
mov ebx, 1
push edi
mov eax, dword ptr [esi + 068h]
db 084h,0C3h ; test bl, al
jne short loc_7e4565
push offset aMissingIhdrB_7
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e4532:
mov al, byte ptr [esi + 0126h]
cmp al, 3
jne near ptr loc_7e46c4
mov al, byte ptr [esi + 068h]
mov edi, dword ptr [esp + 0128h]
test al, 2
jne near ptr loc_7e4625
push offset aMissingPlteB_1
push esi
call near ptr sub_7d3510
add esp, 8
jmp near ptr loc_7e4680
loc_7e4565:
test al, 4
je short loc_7e45be
push offset aInvalidTrnsAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 0130h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe near ptr loc_7e4721
loc_7e4590:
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
ja short loc_7e4590
jmp near ptr loc_7e4721
loc_7e45be:
test ebp, ebp
je near ptr loc_7e4532
test byte ptr [ebp + 8], 010h
je near ptr loc_7e4532
push offset aDuplicateTrnsC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 0130h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe near ptr loc_7e4721
loc_7e45f7:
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
ja short loc_7e45f7
jmp near ptr loc_7e4721
loc_7e4625:
xor eax, eax
mov ax, word ptr [esi + 0118h]
cmp edi, eax
jbe short loc_7e4680
push offset aIncorrectTrnsC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe near ptr loc_7e4721
loc_7e4652:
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
ja short loc_7e4652
jmp near ptr loc_7e4721
loc_7e4680:
test edi, edi
jne short loc_7e469d
push offset aZeroLengthTrns
push esi
call near ptr sub_7d3510
push esi
call near ptr sub_7e1bf0
add esp, 0Ch
jmp near ptr loc_7e4747
loc_7e469d:
lea ecx, [esp + 01Ch]
push edi
push ecx
push esi
call near ptr sub_7da850
lea edx, [esp + 028h]
push edi
push edx
push esi
call near ptr sub_7d2e30
add esp, 018h
mov word ptr [esi + 011Ah], di
jmp near ptr loc_7e487b
loc_7e46c4:
cmp al, 2
jne near ptr loc_7e480b
mov edi, dword ptr [esp + 0128h]
cmp edi, 6
je near ptr loc_7e479f
push offset aIncorrectTrnsC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 010h], eax
jbe short loc_7e4721
loc_7e46f8:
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
ja short loc_7e46f8
loc_7e4721:
test edi, edi
je short loc_7e473e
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
loc_7e473e:
push esi
call near ptr sub_7e1bf0
add esp, 4
loc_7e4747:
test eax, eax
je near ptr loc_7e48d1
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e4761
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e476d
loc_7e4761:
test al, al
jne short loc_7e4786
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e4786
loc_7e476d:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
loc_7e4786:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
loc_7e479f:
lea eax, [esp + 014h]
push 6
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 020h]
push 6
push ecx
push esi
call near ptr sub_7d2e30
movzx dx, byte ptr [esp + 02Ch]
movzx ax, byte ptr [esp + 02Dh]
shl edx, 8
add edx, eax
mov eax, dword ptr [esp + 02Eh]
xor cx, cx
mov word ptr [esi + 018Eh], dx
mov cl, al
xor dx, dx
shl ecx, 8
mov dl, ah
mov ax, word ptr [esp + 030h]
add ecx, edx
xor dx, dx
mov word ptr [esi + 0190h], cx
xor cx, cx
mov cl, al
mov dl, ah
shl ecx, 8
add esp, 018h
add ecx, edx
mov word ptr [esi + 0192h], cx
jmp short loc_7e4874
loc_7e480b:
test al, al
jne near ptr loc_7e48b5
mov edi, dword ptr [esp + 0128h]
cmp edi, 2
je short loc_7e483f
push offset aIncorrectTrnsC
push esi
call near ptr sub_7d3510
push edi
push esi
call near ptr sub_7e1aa0
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
loc_7e483f:
lea eax, [esp + 014h]
push 2
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 020h]
push 2
push ecx
push esi
call near ptr sub_7d2e30
movzx dx, byte ptr [esp + 02Ch]
movzx ax, byte ptr [esp + 02Dh]
shl edx, 8
add esp, 018h
add edx, eax
mov word ptr [esi + 0194h], dx
loc_7e4874:
mov word ptr [esi + 011Ah], bx
loc_7e487b:
push 0
push esi
call near ptr sub_7e1aa0
add esp, 8
test eax, eax
jne short loc_7e48d1
xor edx, edx
lea ecx, [esi + 018Ch]
mov dx, word ptr [esi + 011Ah]
push ecx
lea eax, [esp + 020h]
push edx
push eax
push ebp
push esi
call near ptr sub_7d2630
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
loc_7e48b5:
push offset aTrnsChunkNotAl
push esi
call near ptr sub_7d3510
mov ecx, dword ptr [esp + 0130h]
push ecx
push esi
call near ptr sub_7e1aa0
add esp, 010h
loc_7e48d1:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010Ch
ret
db 090h,090h,090h,090h
.text ends
end
