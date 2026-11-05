.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aDecompressionE:byte
extern aExtraCompresse:byte
extern aIdat:byte
extern aInvalidAttempt:byte
extern aNotEnoughImage:byte
extern sub_7d2e10:near
extern sub_7d34f0:near
extern sub_7d6ff0:near
extern sub_7da850:near
extern sub_7decc0:near
extern sub_7e1410:near
extern sub_7e19f0:near
extern sub_7e1a70:near
extern sub_7e1aa0:near
extern sub_7e6870:near
extern sub_7e6b90:near
extern sub_7e6fc0:near
extern sub_7e71a0:near
extern sub_7e7530:near
extern unk_8831fc:byte
extern unk_883218:byte
extern unk_88321c:byte
extern unk_883220:byte
extern unk_883224:byte
extern unk_883228:byte
extern unk_88322c:byte
public sub_7d3e90
public loc_7d3ea4
public loc_7d3ed4
public loc_7d3eef
public loc_7d3ef0
public loc_7d3efa
public loc_7d3f05
public loc_7d3f1b
public loc_7d3f2c
public loc_7d3f68
public loc_7d3f83
public loc_7d3f9a
public loc_7d3fd9
public loc_7d3feb
public loc_7d4002
public loc_7d400f
public loc_7d4023
public loc_7d4040
public loc_7d405b
public loc_7d40ab
public loc_7d40b5
public loc_7d40d4
public loc_7d40f3
public loc_7d4116
public loc_7d4120
public loc_7d4130
public loc_7d414b
public loc_7d4159
public loc_7d416a
public loc_7d41e4
public loc_7d4213
public loc_7d4235
public loc_7d4257
public loc_7d4271
public loc_7d4288
public loc_7d4295
public loc_7d429f
public loc_7d42c8
public loc_7d42cc
.text segment byte public use32 'CODE'
sub_7d3e90:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 06Ch], 040h
jne short loc_7d3ea4
push esi
call near ptr sub_7e7530
add esp, 4
loc_7d3ea4:
mov al, byte ptr [esi + 0123h]
test al, al
db 0Fh,084h,05Dh,01h,00h,00h ; je 0x7d400f
test byte ptr [esi + 070h], 2
db 0Fh,084h,053h,01h,00h,00h ; je 0x7d400f
xor eax, eax
mov al, byte ptr [esi + 0124h]
cmp eax, 6
db 0Fh,087h,042h,01h,00h,00h ; ja 0x7d400f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7d42cc]
dd offset loc_7d42cc
loc_7d3ed4:
test byte ptr [esi + 0E4h], 7
je near ptr loc_7d400f
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7d3efa
mov ecx, dword ptr ds:[unk_883218]
loc_7d3eef:
push ecx
loc_7d3ef0:
push eax
push esi
call near ptr sub_7e6870
add esp, 0Ch
loc_7d3efa:
push esi
call near ptr sub_7e71a0
add esp, 4
pop esi
ret
loc_7d3f05:
test byte ptr [esi + 0E4h], 7
jne short loc_7d3f1b
cmp dword ptr [esi + 0C8h], 5
jae near ptr loc_7d400f
loc_7d3f1b:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7d3efa
mov edx, dword ptr ds:[unk_88321c]
push edx
jmp short loc_7d3ef0
loc_7d3f2c:
mov eax, dword ptr [esi + 0E4h]
mov ecx, eax
and ecx, 7
cmp cl, 4
je near ptr loc_7d400f
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7d3efa
test al, 4
je short loc_7d3efa
mov edx, dword ptr ds:[unk_883220]
push edx
push ecx
push esi
call near ptr sub_7e6870
add esp, 0Ch
push esi
call near ptr sub_7e71a0
add esp, 4
pop esi
ret
loc_7d3f68:
mov cl, byte ptr [esi + 0E4h]
mov eax, 3
db 084h,0C8h ; test al, cl
jne short loc_7d3f83
cmp dword ptr [esi + 0C8h], eax
jae near ptr loc_7d400f
loc_7d3f83:
mov eax, dword ptr [esp + 010h]
test eax, eax
je near ptr loc_7d3efa
mov ecx, dword ptr ds:[unk_883224]
jmp near ptr loc_7d3eef
loc_7d3f9a:
mov eax, dword ptr [esi + 0E4h]
mov edx, eax
and edx, 3
cmp dl, 2
je short loc_7d400f
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je near ptr loc_7d3efa
test al, 2
je near ptr loc_7d3efa
mov eax, dword ptr ds:[unk_883228]
push eax
push ecx
push esi
call near ptr sub_7e6870
add esp, 0Ch
push esi
call near ptr sub_7e71a0
add esp, 4
pop esi
ret
loc_7d3fd9:
test byte ptr [esi + 0E4h], 1
jne short loc_7d3feb
cmp dword ptr [esi + 0C8h], 2
jae short loc_7d400f
loc_7d3feb:
mov eax, dword ptr [esp + 010h]
test eax, eax
je near ptr loc_7d3efa
mov ecx, dword ptr ds:[unk_88322c]
jmp near ptr loc_7d3eef
loc_7d4002:
test byte ptr [esi + 0E4h], 1
je near ptr loc_7d3efa
loc_7d400f:
test byte ptr [esi + 068h], 4
jne short loc_7d4023
push offset aInvalidAttempt
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d4023:
mov edx, dword ptr [esi + 0ECh]
mov eax, dword ptr [esi + 0DCh]
push ebp
push edi
mov dword ptr [esi + 080h], edx
mov dword ptr [esi + 084h], eax
lea ebp, [esi + 074h]
loc_7d4040:
mov eax, dword ptr [esi + 078h]
test eax, eax
jne near ptr loc_7d40f3
mov eax, dword ptr [esi + 010Ch]
test eax, eax
jne short loc_7d40b5
lea edi, [esi + 011Ch]
loc_7d405b:
push 0
push esi
call near ptr sub_7e1aa0
lea ecx, [esp + 018h]
push 4
push ecx
push esi
call near ptr sub_7da850
lea edx, [esp + 024h]
push edx
call near ptr sub_7e19f0
push esi
mov dword ptr [esi + 010Ch], eax
call near ptr sub_7d2e10
push 4
push edi
push esi
call near ptr sub_7e1a70
mov ecx, dword ptr [edi]
mov eax, offset aIdat
add esp, 028h
cmp ecx, dword ptr [eax]
je short loc_7d40ab
push offset aNotEnoughImage
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d40ab:
mov eax, dword ptr [esi + 010Ch]
test eax, eax
je short loc_7d405b
loc_7d40b5:
mov eax, dword ptr [esi + 0B0h]
mov ecx, dword ptr [esi + 010Ch]
mov edx, dword ptr [esi + 0ACh]
cmp eax, ecx
mov dword ptr [esi + 078h], eax
mov dword ptr [ebp], edx
jbe short loc_7d40d4
mov dword ptr [esi + 078h], ecx
loc_7d40d4:
mov eax, dword ptr [esi + 078h]
push eax
push edx
push esi
call near ptr sub_7e1a70
mov ecx, dword ptr [esi + 078h]
mov eax, dword ptr [esi + 010Ch]
add esp, 0Ch
sub eax, ecx
mov dword ptr [esi + 010Ch], eax
loc_7d40f3:
push 1
push ebp
call near ptr sub_7e1410
add esp, 8
cmp eax, 1
je short loc_7d4130
test eax, eax
je short loc_7d4120
mov eax, dword ptr [esi + 08Ch]
test eax, eax
jne short loc_7d4116
mov eax, offset aDecompressionE
loc_7d4116:
push eax
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d4120:
mov eax, dword ptr [esi + 084h]
test eax, eax
jne near ptr loc_7d4040
jmp short loc_7d416a
loc_7d4130:
mov eax, dword ptr [esi + 084h]
test eax, eax
jne short loc_7d414b
mov eax, dword ptr [esi + 078h]
test eax, eax
jne short loc_7d414b
mov eax, dword ptr [esi + 010Ch]
test eax, eax
je short loc_7d4159
loc_7d414b:
push offset aExtraCompresse
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7d4159:
mov ecx, dword ptr [esi + 068h]
mov eax, dword ptr [esi + 06Ch]
or ecx, 8
or al, 020h
mov dword ptr [esi + 068h], ecx
mov dword ptr [esi + 06Ch], eax
loc_7d416a:
mov al, byte ptr [esi + 012Ah]
mov ecx, dword ptr [esi + 0E0h]
mov byte ptr [esi + 010Ah], al
mov al, byte ptr [esi + 0127h]
mov byte ptr [esi + 0109h], al
mov al, byte ptr [esi + 0129h]
mov byte ptr [esi + 010Bh], al
mov dl, byte ptr [esi + 0126h]
and eax, 0FFh
mov byte ptr [esi + 0108h], dl
imul eax, ecx
lea edx, [esi + 0100h]
add eax, 7
shr eax, 3
mov dword ptr [edx], ecx
mov ecx, dword ptr [esi + 0ECh]
mov dword ptr [esi + 0104h], eax
pop edi
mov al, byte ptr [ecx]
pop ebp
test al, al
je short loc_7d41e4
and eax, 0FFh
push eax
mov eax, dword ptr [esi + 0E8h]
inc eax
inc ecx
push eax
push ecx
push edx
push esi
call near ptr sub_7e6fc0
add esp, 014h
loc_7d41e4:
mov ecx, dword ptr [esi + 0D8h]
mov edx, dword ptr [esi + 0ECh]
mov eax, dword ptr [esi + 0E8h]
inc ecx
push ecx
push edx
push eax
push esi
call near ptr sub_7decc0
mov eax, dword ptr [esi + 070h]
add esp, 010h
test eax, eax
je short loc_7d4213
push esi
call near ptr sub_7d6ff0
add esp, 4
loc_7d4213:
mov al, byte ptr [esi + 0123h]
test al, al
je short loc_7d4271
test byte ptr [esi + 070h], 2
je short loc_7d4271
cmp byte ptr [esi + 0124h], 6
jae short loc_7d4235
push esi
call near ptr sub_7e6b90
add esp, 4
loc_7d4235:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7d4257
xor ecx, ecx
mov cl, byte ptr [esi + 0124h]
mov edx, dword ptr [ecx*4 + unk_883218]
push edx
push eax
push esi
call near ptr sub_7e6870
add esp, 0Ch
loc_7d4257:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7d429f
xor ecx, ecx
mov cl, byte ptr [esi + 0124h]
mov edx, dword ptr [ecx*4 + unk_8831fc]
push edx
jmp short loc_7d4295
loc_7d4271:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7d4288
push 0FFh
push eax
push esi
call near ptr sub_7e6870
add esp, 0Ch
loc_7d4288:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_7d429f
push 0FFh
loc_7d4295:
push eax
push esi
call near ptr sub_7e6870
add esp, 0Ch
loc_7d429f:
push esi
call near ptr sub_7e71a0
mov eax, dword ptr [esi + 0198h]
add esp, 4
test eax, eax
je short loc_7d42c8
mov edx, dword ptr [esi + 0E4h]
xor ecx, ecx
mov cl, byte ptr [esi + 0124h]
push ecx
push edx
push esi
call eax
add esp, 0Ch
loc_7d42c8:
pop esi
ret
mov edi, edi
loc_7d42cc:
dd offset loc_7d3ed4
dd offset loc_7d3f05
dd offset loc_7d3f2c
dd offset loc_7d3f68
dd offset loc_7d3f9a
dd offset loc_7d3fd9
dd offset loc_7d4002
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
