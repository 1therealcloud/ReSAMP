.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_1_3:byte
extern aIhdr:byte
extern aInvalidBitDe_0:byte
extern aInvalidBitDe_1:byte
extern aInvalidBitDe_2:byte
extern aInvalidBitDe_3:byte
extern aInvalidBitDe_4:byte
extern aInvalidCompres:byte
extern aInvalidFilterT:byte
extern aInvalidImageCo:byte
extern aInvalidInterla:byte
extern sub_7d2be0:near
extern sub_7d2da0:near
extern sub_7d2e00:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7df4b0:near
public sub_7dab30
public loc_7dab4d
public loc_7dab64
public loc_7dab6e
public loc_7dab8a
public loc_7dab96
public loc_7dabad
public loc_7dabba
public loc_7dabc1
public loc_7dabdd
public loc_7dabe6
public loc_7dac02
public loc_7dac0b
public loc_7dac10
public loc_7dac1d
public loc_7dac3b
public loc_7dac59
public loc_7dac7d
public loc_7dae18
public loc_7dae1e
public loc_7dae39
public loc_7dae3f
public loc_7dae4d
public loc_7dae57
public loc_7dae65
public loc_7dae6f
public loc_7daecc
public loc_7daee8
public loc_7daef0
public loc_7daf00
public loc_7daf08
.text segment byte public use32 'CODE'
sub_7dab30:
mov eax, dword ptr [esp + 014h]
sub esp, 010h
cmp eax, 6
push ebx
mov ebx, dword ptr [esp + 024h]
push esi
db 0Fh,087h,0C5h,00h,00h,00h ; ja 0x7dac0b
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7daecc]
dd offset loc_7daecc
loc_7dab4d:
lea eax, [ebx - 1]
cmp eax, 0Fh
db 077h,0Fh ; ja 0x7dab64
xor ecx, ecx
db 08Ah,088h ; mov cl, byte ptr [eax + 0x7daef0]
dd offset loc_7daef0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7daee8]
dd offset loc_7daee8
loc_7dab64:
push offset aInvalidBitDe_0
db 0E9h,0A2h,00h,00h,00h ; jmp 0x7dac10
loc_7dab6e:
mov esi, dword ptr [esp + 01Ch]
cmp ebx, 8
je short loc_7dab8a
cmp ebx, 010h
je short loc_7dab8a
push offset aInvalidBitDe_1
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7dab8a:
mov byte ptr [esi + 012Ah], 3
db 0E9h,087h,00h,00h,00h ; jmp 0x7dac1d
loc_7dab96:
lea eax, [ebx - 1]
cmp eax, 7
db 077h,01Ch ; ja 0x7dabba
xor edx, edx
db 08Ah,090h ; mov dl, byte ptr [eax + 0x7daf08]
dd offset loc_7daf08
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x7daf00]
dd offset loc_7daf00
loc_7dabad:
mov esi, dword ptr [esp + 01Ch]
mov byte ptr [esi + 012Ah], 1
jmp short loc_7dac1d
loc_7dabba:
push offset aInvalidBitDe_2
jmp short loc_7dac10
loc_7dabc1:
mov esi, dword ptr [esp + 01Ch]
cmp ebx, 8
je short loc_7dabdd
cmp ebx, 010h
je short loc_7dabdd
push offset aInvalidBitDe_3
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7dabdd:
mov byte ptr [esi + 012Ah], 2
jmp short loc_7dac1d
loc_7dabe6:
mov esi, dword ptr [esp + 01Ch]
cmp ebx, 8
je short loc_7dac02
cmp ebx, 010h
je short loc_7dac02
push offset aInvalidBitDe_4
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7dac02:
mov byte ptr [esi + 012Ah], 4
jmp short loc_7dac1d
loc_7dac0b:
push offset aInvalidImageCo
loc_7dac10:
mov esi, dword ptr [esp + 020h]
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7dac1d:
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_7dac3b
push offset aInvalidCompres
push esi
call near ptr sub_7d3510
add esp, 8
mov dword ptr [esp + 030h], 0
loc_7dac3b:
mov eax, dword ptr [esp + 034h]
test eax, eax
je short loc_7dac59
push offset aInvalidFilterT
push esi
call near ptr sub_7d3510
add esp, 8
mov dword ptr [esp + 034h], 0
loc_7dac59:
mov eax, dword ptr [esp + 038h]
test eax, eax
je short loc_7dac7d
cmp eax, 1
je short loc_7dac7d
push offset aInvalidInterla
push esi
call near ptr sub_7d3510
mov eax, 1
add esp, 8
mov dword ptr [esp + 038h], eax
loc_7dac7d:
mov byte ptr [esi + 0123h], al
mov al, byte ptr [esi + 012Ah]
imul bl
mov cl, byte ptr [esp + 02Ch]
mov byte ptr [esi + 0129h], al
mov byte ptr [esi + 0126h], cl
mov ecx, dword ptr [esp + 020h]
and eax, 0FFh
mov edx, dword ptr [esp + 024h]
imul eax, ecx
add eax, 7
mov dword ptr [esi + 0C8h], ecx
shr eax, 3
mov dword ptr [esi + 0D8h], eax
mov al, byte ptr [esi + 012Ah]
mov byte ptr [esi + 012Bh], al
mov eax, ecx
shr eax, 018h
mov byte ptr [esp + 8], al
mov eax, ecx
shr eax, 010h
mov byte ptr [esp + 9], al
mov eax, ecx
shr eax, 8
mov dword ptr [esi + 0D4h], ecx
mov byte ptr [esp + 0Ah], al
mov byte ptr [esp + 0Bh], cl
mov ecx, edx
mov eax, edx
mov dword ptr [esi + 0CCh], edx
shr ecx, 018h
shr eax, 010h
mov byte ptr [esp + 0Ch], cl
mov byte ptr [esp + 0Dh], al
mov al, byte ptr [esp + 030h]
mov ecx, edx
mov byte ptr [esp + 0Fh], dl
mov dl, byte ptr [esp + 02Ch]
shr ecx, 8
mov byte ptr [esp + 012h], al
lea eax, [esp + 01Ch]
mov byte ptr [esi + 0127h], bl
mov byte ptr [esi + 0128h], bl
mov byte ptr [esp + 0Eh], cl
mov cl, byte ptr [esp + 034h]
mov byte ptr [esp + 010h], bl
mov byte ptr [esp + 011h], dl
mov dl, byte ptr [esp + 038h]
push 4
xor ebx, ebx
push eax
push esi
mov byte ptr [esp + 01Fh], cl
mov byte ptr [esp + 020h], dl
mov byte ptr [esp + 028h], bl
mov byte ptr [esp + 029h], bl
mov byte ptr [esp + 02Ah], bl
mov byte ptr [esp + 02Bh], 0Dh
call near ptr sub_7d2be0
push 4
push offset aIhdr
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aIhdr
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 030h]
push 0Dh
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 03Ch]
push 0Dh
push edx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 01Ch], cl
mov byte ptr [esp + 01Dh], dl
mov ecx, eax
lea edx, [esp + 01Ch]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 02Ah], cl
mov byte ptr [esp + 02Bh], al
call near ptr sub_7d2be0
mov al, byte ptr [esi + 0125h]
add esp, 0Ch
db 03Ah,0C3h ; cmp al, bl
mov dword ptr [esi + 094h], offset sub_7d2da0
mov dword ptr [esi + 098h], offset sub_7d2e00
mov dword ptr [esi + 09Ch], esi
mov ecx, 8
jne short loc_7dae1e
cmp byte ptr [esi + 0126h], 3
je short loc_7dae18
cmp byte ptr [esi + 0127h], cl
jb short loc_7dae18
mov byte ptr [esi + 0125h], 0F8h
jmp short loc_7dae1e
loc_7dae18:
mov byte ptr [esi + 0125h], cl
loc_7dae1e:
mov eax, dword ptr [esi + 06Ch]
test al, 1
jne short loc_7dae3f
cmp byte ptr [esi + 0125h], cl
je short loc_7dae39
mov dword ptr [esi + 0C4h], 1
jmp short loc_7dae3f
loc_7dae39:
mov dword ptr [esi + 0C4h], ebx
loc_7dae3f:
test al, 2
jne short loc_7dae4d
mov dword ptr [esi + 0B4h], 0FFFFFFFFh
loc_7dae4d:
test al, 4
jne short loc_7dae57
mov dword ptr [esi + 0C0h], ecx
loc_7dae57:
db 084h,0C1h ; test cl, al
jne short loc_7dae65
mov dword ptr [esi + 0BCh], 0Fh
loc_7dae65:
test al, 010h
jne short loc_7dae6f
mov dword ptr [esi + 0B8h], ecx
loc_7dae6f:
mov eax, dword ptr [esi + 0C4h]
mov ecx, dword ptr [esi + 0C0h]
mov edx, dword ptr [esi + 0BCh]
push 038h
push offset a1_1_3
push eax
mov eax, dword ptr [esi + 0B8h]
push ecx
mov ecx, dword ptr [esi + 0B4h]
push edx
push eax
lea edx, [esi + 074h]
push ecx
push edx
call near ptr sub_7df4b0
mov eax, dword ptr [esi + 0ACh]
mov ecx, dword ptr [esi + 0B0h]
add esp, 020h
mov dword ptr [esi + 080h], eax
mov dword ptr [esi + 084h], ecx
mov dword ptr [esi + 068h], 1
pop esi
pop ebx
add esp, 010h
ret
mov edi, edi
loc_7daecc:
dd offset loc_7dab4d
dd offset loc_7dac0b
dd offset loc_7dab6e
dd offset loc_7dab96
dd offset loc_7dabc1
dd offset loc_7dac0b
dd offset loc_7dabe6
loc_7daee8:
dd offset loc_7dabad
dd offset loc_7dab64
loc_7daef0:
db 00h,00h,01h,00h,01h,01h,01h,00h,01h,01h,01h,01h,01h,01h,01h,00h
loc_7daf00:
dd offset loc_7dabad
dd offset loc_7dabba
loc_7daf08:
db 00h,00h,01h,00h,01h,01h,01h,00h
.text ends
end
