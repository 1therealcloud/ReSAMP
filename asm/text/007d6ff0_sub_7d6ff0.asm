.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aNullRowBuffer:byte
extern aPng_do_ditherR:byte
extern aPng_do_rgb_to_:byte
extern loc_600000:near
extern sub_7d1470:near
extern sub_7d14a0:near
extern sub_7d14d0:near
extern sub_7d1520:near
extern sub_7d1730:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d7470:near
extern sub_7d75a0:near
extern sub_7d77c0:near
extern sub_7d78c0:near
extern sub_7d7990:near
extern sub_7d7c00:near
extern sub_7d7d40:near
extern sub_7d8520:near
extern sub_7d95b0:near
extern sub_7d99a0:near
extern sub_7d9bd0:near
extern sub_7d9f60:near
public sub_7d6ff0
public loc_7d700d
public loc_7d704f
public loc_7d7071
public loc_7d7082
public loc_7d708a
public loc_7d70af
public loc_7d70f3
public loc_7d710a
public loc_7d7131
public loc_7d714b
public loc_7d71a8
public loc_7d71c7
public loc_7d71fc
public loc_7d7230
public loc_7d723c
public loc_7d7266
public loc_7d72a9
public loc_7d72c6
public loc_7d72ea
public loc_7d7307
public loc_7d7324
public loc_7d7344
public loc_7d736b
public loc_7d7397
public loc_7d73b7
public loc_7d73d7
public loc_7d73f4
public loc_7d7419
public loc_7d7426
public loc_7d7433
public loc_7d745f
.text segment byte public use32 'CODE'
sub_7d6ff0:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0ECh]
test eax, eax
jne short loc_7d700d
push offset aNullRowBuffer
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d700d:
mov eax, dword ptr [esi + 070h]
test ah, 010h
je short loc_7d708a
cmp byte ptr [esi + 0108h], 3
jne short loc_7d704f
mov ecx, dword ptr [esi + 0188h]
mov edx, dword ptr [esi + 0114h]
xor eax, eax
mov ax, word ptr [esi + 011Ah]
push eax
mov eax, dword ptr [esi + 0ECh]
push ecx
inc eax
push edx
lea ecx, [esi + 0100h]
push eax
push ecx
call near ptr sub_7d99a0
add esp, 014h
jmp short loc_7d708a
loc_7d704f:
cmp word ptr [esi + 011Ah], 0
je short loc_7d7071
mov eax, dword ptr [esi + 0ECh]
lea edx, [esi + 018Ch]
inc eax
push edx
lea ecx, [esi + 0100h]
push eax
push ecx
jmp short loc_7d7082
loc_7d7071:
mov edx, dword ptr [esi + 0ECh]
push 0
inc edx
lea eax, [esi + 0100h]
push edx
push eax
loc_7d7082:
call near ptr sub_7d9bd0
add esp, 0Ch
loc_7d708a:
test dword ptr [esi + 070h], 040000h
je short loc_7d70af
mov ecx, dword ptr [esi + 0ECh]
push 080h
inc ecx
lea edx, [esi + 0100h]
push ecx
push edx
call near ptr sub_7d1520
add esp, 0Ch
loc_7d70af:
test dword ptr [esi + 070h], offset loc_600000
je short loc_7d710a
mov eax, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc eax
push eax
push ecx
push esi
call near ptr sub_7d7d40
add esp, 0Ch
test eax, eax
je short loc_7d710a
mov eax, dword ptr [esi + 070h]
mov byte ptr [esi + 01D8h], 1
cmp eax, 0400000h
jne short loc_7d70f3
push offset aPng_do_rgb_to_
push esi
call near ptr sub_7d3510
add esp, 8
loc_7d70f3:
cmp dword ptr [esi + 070h], 0200000h
jne short loc_7d710a
push offset aPng_do_rgb_to_
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d710a:
mov eax, dword ptr [esi + 070h]
test ah, 040h
je short loc_7d7131
mov eax, dword ptr [esi + 068h]
test ah, 8
jne short loc_7d7131
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0100h]
inc edx
push edx
push eax
call near ptr sub_7d7c00
add esp, 8
loc_7d7131:
mov al, byte ptr [esi + 070h]
test al, al
jns short loc_7d71a8
cmp word ptr [esi + 011Ah], 0
jne short loc_7d714b
test byte ptr [esi + 0126h], 4
je short loc_7d71a8
loc_7d714b:
mov ecx, dword ptr [esi + 0158h]
mov edx, dword ptr [esi + 0178h]
mov eax, dword ptr [esi + 0174h]
push ecx
mov ecx, dword ptr [esi + 0170h]
push edx
mov edx, dword ptr [esi + 016Ch]
push eax
mov eax, dword ptr [esi + 0168h]
push ecx
mov ecx, dword ptr [esi + 0164h]
push edx
push eax
lea edx, [esi + 0142h]
push ecx
push edx
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0138h]
lea ecx, [esi + 018Ch]
push eax
inc edx
push ecx
lea eax, [esi + 0100h]
push edx
push eax
call near ptr sub_7d8520
add esp, 030h
loc_7d71a8:
mov eax, dword ptr [esi + 070h]
test ah, 020h
je short loc_7d71fc
test al, al
jns short loc_7d71c7
cmp word ptr [esi + 011Ah], 0
jne short loc_7d71fc
test byte ptr [esi + 0126h], 4
jne short loc_7d71fc
loc_7d71c7:
cmp byte ptr [esi + 0126h], 3
je short loc_7d71fc
mov ecx, dword ptr [esi + 0158h]
mov edx, dword ptr [esi + 0170h]
mov eax, dword ptr [esi + 0164h]
push ecx
mov ecx, dword ptr [esi + 0ECh]
push edx
inc ecx
push eax
lea edx, [esi + 0100h]
push ecx
push edx
call near ptr sub_7d95b0
add esp, 014h
loc_7d71fc:
mov eax, dword ptr [esi + 070h]
test ah, 4
je short loc_7d7266
mov eax, dword ptr [esi + 0ECh]
mov cl, byte ptr [esi + 0109h]
inc eax
cmp cl, 010h
jne short loc_7d7266
mov ecx, eax
mov edx, eax
xor eax, eax
mov al, byte ptr [esi + 010Ah]
imul eax, dword ptr [esi + 0100h]
test eax, eax
jbe short loc_7d723c
push edi
mov edi, eax
loc_7d7230:
mov al, byte ptr [ecx]
add ecx, 2
mov byte ptr [edx], al
inc edx
dec edi
jne short loc_7d7230
pop edi
loc_7d723c:
mov al, byte ptr [esi + 010Ah]
mov byte ptr [esi + 0109h], 8
mov cl, al
and eax, 0FFh
shl cl, 3
imul eax, dword ptr [esi + 0100h]
mov byte ptr [esi + 010Bh], cl
mov dword ptr [esi + 0104h], eax
loc_7d7266:
test byte ptr [esi + 070h], 040h
je short loc_7d72a9
mov edx, dword ptr [esi + 01A4h]
mov ecx, dword ptr [esi + 0ECh]
mov eax, dword ptr [esi + 01A0h]
push edx
inc ecx
push eax
lea edx, [esi + 0100h]
push ecx
push edx
call near ptr sub_7d9f60
mov eax, dword ptr [esi + 0104h]
add esp, 010h
test eax, eax
jne short loc_7d72a9
push offset aPng_do_ditherR
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d72a9:
test byte ptr [esi + 070h], 020h
je short loc_7d72c6
mov eax, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc eax
push eax
push ecx
call near ptr sub_7d1470
add esp, 8
loc_7d72c6:
test byte ptr [esi + 070h], 8
je short loc_7d72ea
mov eax, dword ptr [esi + 0ECh]
lea edx, [esi + 0181h]
inc eax
push edx
lea ecx, [esi + 0100h]
push eax
push ecx
call near ptr sub_7d75a0
add esp, 0Ch
loc_7d72ea:
test byte ptr [esi + 070h], 4
je short loc_7d7307
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0100h]
inc edx
push edx
push eax
call near ptr sub_7d7470
add esp, 8
loc_7d7307:
test byte ptr [esi + 070h], 1
je short loc_7d7324
mov ecx, dword ptr [esi + 0ECh]
lea edx, [esi + 0100h]
inc ecx
push ecx
push edx
call near ptr sub_7d1730
add esp, 8
loc_7d7324:
test dword ptr [esi + 070h], 010000h
je short loc_7d7344
mov eax, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc eax
push eax
push ecx
call near ptr sub_7d14d0
add esp, 8
loc_7d7344:
mov eax, dword ptr [esi + 070h]
test ah, 040h
je short loc_7d736b
mov eax, dword ptr [esi + 068h]
test ah, 8
je short loc_7d736b
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0100h]
inc edx
push edx
push eax
call near ptr sub_7d7c00
add esp, 8
loc_7d736b:
mov eax, dword ptr [esi + 070h]
test ah, ah
jns short loc_7d7397
mov ecx, dword ptr [esi + 06Ch]
mov eax, dword ptr [esi + 0ECh]
xor edx, edx
push ecx
mov dx, word ptr [esi + 012Eh]
inc eax
push edx
lea ecx, [esi + 0100h]
push eax
push ecx
call near ptr sub_7d7990
add esp, 010h
loc_7d7397:
test dword ptr [esi + 070h], 080000h
je short loc_7d73b7
mov edx, dword ptr [esi + 0ECh]
lea eax, [esi + 0100h]
inc edx
push edx
push eax
call near ptr sub_7d78c0
add esp, 8
loc_7d73b7:
test dword ptr [esi + 070h], 020000h
je short loc_7d73d7
mov ecx, dword ptr [esi + 0ECh]
lea edx, [esi + 0100h]
inc ecx
push ecx
push edx
call near ptr sub_7d77c0
add esp, 8
loc_7d73d7:
test byte ptr [esi + 070h], 010h
je short loc_7d73f4
mov eax, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc eax
push eax
push ecx
call near ptr sub_7d14a0
add esp, 8
loc_7d73f4:
test dword ptr [esi + 070h], 0100000h
je short loc_7d745f
mov eax, dword ptr [esi + 058h]
test eax, eax
je short loc_7d7419
mov edx, dword ptr [esi + 0ECh]
lea ecx, [esi + 0100h]
inc edx
push edx
push ecx
push esi
call eax
add esp, 0Ch
loc_7d7419:
mov al, byte ptr [esi + 064h]
test al, al
je short loc_7d7426
mov byte ptr [esi + 0109h], al
loc_7d7426:
mov al, byte ptr [esi + 065h]
test al, al
je short loc_7d7433
mov byte ptr [esi + 010Ah], al
loc_7d7433:
mov al, byte ptr [esi + 010Ah]
mov edx, dword ptr [esi + 0100h]
imul byte ptr [esi + 0109h]
mov byte ptr [esi + 010Bh], al
and eax, 0FFh
imul edx, eax
add edx, 7
shr edx, 3
mov dword ptr [esi + 0104h], edx
loc_7d745f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
