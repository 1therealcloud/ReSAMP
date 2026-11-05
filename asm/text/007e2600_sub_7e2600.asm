.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aIncorrectIendC:byte
extern aNoImageInFile:byte
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
public sub_7e2600
public loc_7e2614
public loc_7e2622
public loc_7e2641
public loc_7e2651
public loc_7e267b
public loc_7e2698
public loc_7e26b9
public loc_7e26be
public loc_7e26c0
public loc_7e2730
public loc_7e273c
public loc_7e2750
public loc_7e275e
.text segment byte public use32 'CODE'
sub_7e2600:
sub esp, 8
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
je short loc_7e2614
test al, 4
jne short loc_7e2622
loc_7e2614:
push offset aNoImageInFile
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e2622:
mov ecx, dword ptr [esi + 068h]
mov edi, dword ptr [esp + 01Ch]
or ecx, 018h
test edi, edi
mov dword ptr [esi + 068h], ecx
je short loc_7e2641
push offset aIncorrectIendC
push esi
call near ptr sub_7d3510
add esp, 8
loc_7e2641:
mov eax, dword ptr [esi + 0B0h]
push ebx
cmp edi, eax
mov dword ptr [esp + 018h], eax
jbe short loc_7e267b
push ebp
loc_7e2651:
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
ja short loc_7e2651
pop ebp
loc_7e267b:
test edi, edi
je short loc_7e2698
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
loc_7e2698:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
mov eax, dword ptr [esi + 06Ch]
pop ebx
je short loc_7e26b9
and eax, 0300h
cmp eax, 0300h
jne short loc_7e26c0
jmp short loc_7e26be
loc_7e26b9:
test ah, 8
je short loc_7e26c0
loc_7e26be:
xor edi, edi
loc_7e26c0:
lea ecx, [esp + 8]
push 4
push ecx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e275e
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 9]
mov ecx, dword ptr [esp + 0Ah]
and edx, 0FFh
shl edx, 8
and eax, 0FFh
mov edi, dword ptr [esi + 0110h]
add edx, eax
mov eax, dword ptr [esp + 0Bh]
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
je short loc_7e275e
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e2730
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e273c
loc_7e2730:
test al, al
jne short loc_7e2750
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e2750
loc_7e273c:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
add esp, 8
ret
loc_7e2750:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
loc_7e275e:
pop edi
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
