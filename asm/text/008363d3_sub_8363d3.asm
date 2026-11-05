.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___addl:near
extern ___shl_12:near
extern ___shr_12:near
extern sub_82aad4:near
extern unk_8e31bc:byte
public sub_8363d3
public loc_836449
public loc_83646b
public loc_83646d
public loc_836483
public loc_836490
public loc_8364a0
public loc_8364bc
public loc_8364e7
public loc_8364f4
public loc_836512
public loc_836530
public loc_836537
public loc_836550
public loc_836559
public loc_836570
public loc_836587
public loc_8365ae
public loc_8365b4
public loc_8365b9
public loc_8365bc
public loc_8365da
public loc_8365e0
public loc_8365fb
.text segment byte public use32 'CODE'
sub_8363d3:
push ebp
mov ebp, esp
sub esp, 028h
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
push ebx
mov ebx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 4], eax
xor eax, eax
xor ecx, ecx
mov cx, word ptr [ebx + 0Ah]
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp - 024h], eax
mov dword ptr [ebp - 020h], eax
mov ax, word ptr [esi + 0Ah]
push edi
mov edi, ecx
mov edx, 07FFFh
and ecx, edx
xor edi, eax
and eax, edx
and edi, 08000h
cmp ax, 07FFFh
lea edx, [ecx + eax*1]
mov dword ptr [ebp + 8], edx
jae near ptr loc_8365e0
cmp cx, 07FFFh
jae near ptr loc_8365e0
cmp dx, 0BFFDh
ja near ptr loc_8365e0
cmp dx, 03FBFh
ja short loc_836449
xor eax, eax
jmp short loc_836483
loc_836449:
test ax, ax
mov edx, 07FFFFFFFh
jne short loc_83646b
inc dword ptr [ebp + 8]
xor eax, eax
test dword ptr [esi + 8], edx
jne short loc_83646d
cmp dword ptr [esi + 4], eax
jne short loc_83646d
cmp dword ptr [esi], eax
jne short loc_83646d
jmp near ptr loc_8365da
loc_83646b:
xor eax, eax
loc_83646d:
cmp cx, ax
jne short loc_836490
inc dword ptr [ebp + 8]
test dword ptr [ebx + 8], edx
jne short loc_836490
cmp dword ptr [ebx + 4], eax
jne short loc_836490
cmp dword ptr [ebx], eax
jne short loc_836490
loc_836483:
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi], eax
jmp near ptr loc_8365fb
loc_836490:
mov dword ptr [ebp - 014h], eax
lea eax, [ebp - 024h]
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp + 0Ch], 5
loc_8364a0:
mov eax, dword ptr [ebp - 014h]
add eax, eax
cmp dword ptr [ebp + 0Ch], 0
jle short loc_8364f4
add eax, esi
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp + 0Ch]
lea ecx, [ebx + 8]
mov dword ptr [ebp - 010h], ecx
mov dword ptr [ebp - 01Ch], eax
loc_8364bc:
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 0Ch]
movzx ecx, word ptr [ecx]
movzx eax, word ptr [eax]
imul eax, ecx
mov ecx, dword ptr [ebp - 8]
add ecx, -4
push ecx
push eax
push dword ptr [ecx]
call near ptr ___addl
add esp, 0Ch
test eax, eax
je short loc_8364e7
mov eax, dword ptr [ebp - 8]
inc word ptr [eax]
loc_8364e7:
add dword ptr [ebp - 0Ch], 2
sub dword ptr [ebp - 010h], 2
dec dword ptr [ebp - 01Ch]
jne short loc_8364bc
loc_8364f4:
add dword ptr [ebp - 8], 2
inc dword ptr [ebp - 014h]
dec dword ptr [ebp + 0Ch]
cmp dword ptr [ebp + 0Ch], 0
jg short loc_8364a0
add dword ptr [ebp + 8], 0C002h
cmp word ptr [ebp + 8], 0
jle short loc_836537
loc_836512:
test byte ptr [ebp - 01Dh], 080h
jne short loc_836530
lea eax, [ebp - 028h]
push eax
call near ptr ___shl_12
add dword ptr [ebp + 8], 0FFFFh
cmp word ptr [ebp + 8], 0
pop ecx
jg short loc_836512
loc_836530:
cmp word ptr [ebp + 8], 0
jg short loc_836570
loc_836537:
add dword ptr [ebp + 8], 0FFFFh
cmp word ptr [ebp + 8], 0
jge short loc_836570
mov eax, dword ptr [ebp + 8]
neg eax
movzx ebx, ax
add dword ptr [ebp + 8], ebx
loc_836550:
test byte ptr [ebp - 028h], 1
je short loc_836559
inc dword ptr [ebp - 018h]
loc_836559:
lea eax, [ebp - 028h]
push eax
call near ptr ___shr_12
dec ebx
pop ecx
jne short loc_836550
cmp dword ptr [ebp - 018h], 0
je short loc_836570
or byte ptr [ebp - 028h], 1
loc_836570:
cmp word ptr [ebp - 028h], 08000h
ja short loc_836587
mov eax, dword ptr [ebp - 028h]
and eax, 01FFFFh
cmp eax, 018000h
jne short loc_8365bc
loc_836587:
cmp dword ptr [ebp - 026h], -1
jne short loc_8365b9
and dword ptr [ebp - 026h], 0
cmp dword ptr [ebp - 022h], -1
jne short loc_8365b4
and dword ptr [ebp - 022h], 0
db 066h,081h,07Dh,0E2h,0FFh,0FFh ; cmp word ptr [ebp - 0x1e], 0xffff
jne short loc_8365ae
inc dword ptr [ebp + 8]
mov word ptr [ebp - 01Eh], 08000h
jmp short loc_8365bc
loc_8365ae:
inc word ptr [ebp - 01Eh]
jmp short loc_8365bc
loc_8365b4:
inc dword ptr [ebp - 022h]
jmp short loc_8365bc
loc_8365b9:
inc dword ptr [ebp - 026h]
loc_8365bc:
mov eax, dword ptr [ebp + 8]
cmp ax, 07FFFh
jae short loc_8365e0
mov cx, word ptr [ebp - 026h]
mov word ptr [esi], cx
mov ecx, dword ptr [ebp - 024h]
mov dword ptr [esi + 2], ecx
mov ecx, dword ptr [ebp - 020h]
mov dword ptr [esi + 6], ecx
or eax, edi
loc_8365da:
mov word ptr [esi + 0Ah], ax
jmp short loc_8365fb
loc_8365e0:
neg di
sbb edi, edi
and dword ptr [esi + 4], 0
and edi, 080000000h
add edi, 07FFF8000h
and dword ptr [esi], 0
mov dword ptr [esi + 8], edi
loc_8365fb:
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
pop edi
pop esi
pop ebx
call near ptr sub_82aad4
leave
ret
.text ends
end
