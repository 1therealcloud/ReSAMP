.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDecompressio_0:byte
extern aExtraCompresse:byte
extern aExtraCompressi:byte
extern aIdat:byte
extern aNotEnoughImage:byte
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7decf0:near
extern sub_7e11e0:near
extern sub_7e1410:near
extern unk_88318c:byte
extern unk_8831a8:byte
extern unk_8831c4:byte
extern unk_8831e0:byte
public sub_7e71a0
public loc_7e71fa
public loc_7e728f
public loc_7e7298
public loc_7e72b9
public loc_7e72d8
public loc_7e72f7
public loc_7e72ff
public loc_7e7301
public loc_7e736b
public loc_7e7377
public loc_7e7384
public loc_7e738f
public loc_7e7392
public loc_7e7410
public loc_7e741e
public loc_7e743c
public loc_7e7463
public loc_7e7486
public loc_7e7490
public loc_7e74b1
public loc_7e74cc
public loc_7e74da
public loc_7e74f5
public loc_7e7506
public loc_7e7514
public loc_7e7528
.text segment byte public use32 'CODE'
sub_7e71a0:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edx, dword ptr [esi + 0E4h]
mov ecx, dword ptr [esi + 0D0h]
inc edx
mov eax, edx
mov dword ptr [esi + 0E4h], edx
cmp eax, ecx
jb near ptr loc_7e7528
mov al, byte ptr [esi + 0123h]
test al, al
je near ptr loc_7e7298
mov eax, dword ptr [esi + 0D8h]
mov ecx, dword ptr [esi + 0E8h]
inc eax
mov dword ptr [esi + 0E4h], 0
push eax
push 0
push ecx
push esi
call near ptr sub_7decf0
add esp, 010h
loc_7e71fa:
mov cl, byte ptr [esi + 0124h]
inc cl
mov bl, cl
mov byte ptr [esi + 0124h], cl
cmp bl, 7
jae near ptr loc_7e7298
mov edx, dword ptr [esi + 0C8h]
mov ecx, ebx
and ecx, 0FFh
shl ecx, 2
mov ebp, dword ptr [ecx + unk_88318c]
mov edi, dword ptr [ecx + unk_8831a8]
sub edx, ebp
lea eax, [edx + edi*1 - 1]
xor edx, edx
div edi
xor edx, edx
mov dl, byte ptr [esi + 0129h]
imul edx, eax
add edx, 7
mov dword ptr [esi + 0E0h], eax
mov al, byte ptr [esi + 070h]
shr edx, 3
inc edx
test al, 2
mov dword ptr [esi + 0DCh], edx
jne short loc_7e728f
mov eax, dword ptr [esi + 0CCh]
mov edx, dword ptr [ecx + unk_8831c4]
mov edi, dword ptr [ecx + unk_8831e0]
sub eax, edx
xor edx, edx
lea eax, [eax + edi*1 - 1]
div edi
mov dword ptr [esi + 0D0h], eax
mov eax, dword ptr [esi + 0E0h]
test eax, eax
je near ptr loc_7e71fa
loc_7e728f:
cmp bl, 7
jb near ptr loc_7e7528
loc_7e7298:
test byte ptr [esi + 06Ch], 020h
jne near ptr loc_7e74f5
lea ecx, [esp + 024h]
mov dword ptr [esi + 084h], 1
mov dword ptr [esi + 080h], ecx
lea ebx, [esi + 074h]
loc_7e72b9:
mov eax, dword ptr [esi + 078h]
test eax, eax
jne near ptr loc_7e7463
mov eax, dword ptr [esi + 010Ch]
test eax, eax
jne near ptr loc_7e741e
lea ebp, [esi + 011Ch]
loc_7e72d8:
mov al, byte ptr [ebp]
mov edi, 1
test al, 020h
je short loc_7e72f7
mov edx, dword ptr [esi + 06Ch]
and edx, 0300h
cmp edx, 0300h
jne short loc_7e7301
jmp short loc_7e72ff
loc_7e72f7:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e7301
loc_7e72ff:
xor edi, edi
loc_7e7301:
lea eax, [esp + 010h]
push 4
push eax
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je short loc_7e7392
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 011h]
mov eax, dword ptr [esp + 012h]
and ecx, 0FFh
shl ecx, 8
and edx, 0FFh
and eax, 0FFh
add ecx, edx
mov edx, dword ptr [esp + 013h]
shl ecx, 8
add ecx, eax
and edx, 0FFh
shl ecx, 8
add ecx, edx
mov edx, dword ptr [esi + 0110h]
xor eax, eax
cmp ecx, edx
setne al
test eax, eax
je short loc_7e7392
mov al, byte ptr [ebp]
and al, 020h
je short loc_7e736b
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e7377
loc_7e736b:
test al, al
jne short loc_7e7384
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e7384
loc_7e7377:
push offset aCrcError
push esi
call near ptr sub_7d3620
jmp short loc_7e738f
loc_7e7384:
push offset aCrcError
push esi
call near ptr sub_7d3550
loc_7e738f:
add esp, 8
loc_7e7392:
lea eax, [esp + 018h]
push 4
push eax
push esi
call near ptr sub_7da850
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 025h]
mov eax, dword ptr [esp + 026h]
and ecx, 0FFh
shl ecx, 8
and edx, 0FFh
and eax, 0FFh
add ecx, edx
mov edx, dword ptr [esp + 027h]
shl ecx, 8
add ecx, eax
and edx, 0FFh
shl ecx, 8
add ecx, edx
push esi
mov dword ptr [esi + 010Ch], ecx
call near ptr sub_7d2e10
push 4
push ebp
push esi
call near ptr sub_7da850
push 4
push ebp
push esi
call near ptr sub_7d2e30
mov ecx, dword ptr [ebp]
mov eax, offset aIdat
add esp, 028h
cmp ecx, dword ptr [eax]
je short loc_7e7410
push offset aNotEnoughImage
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e7410:
mov eax, dword ptr [esi + 010Ch]
test eax, eax
je near ptr loc_7e72d8
loc_7e741e:
mov eax, dword ptr [esi + 0B0h]
mov ecx, dword ptr [esi + 010Ch]
mov edi, dword ptr [esi + 0ACh]
cmp eax, ecx
mov dword ptr [esi + 078h], eax
mov dword ptr [ebx], edi
jbe short loc_7e743c
mov dword ptr [esi + 078h], ecx
loc_7e743c:
mov ebp, dword ptr [esi + 078h]
push ebp
push edi
push esi
call near ptr sub_7da850
push ebp
push edi
push esi
call near ptr sub_7d2e30
mov edx, dword ptr [esi + 078h]
mov eax, dword ptr [esi + 010Ch]
add esp, 018h
sub eax, edx
mov dword ptr [esi + 010Ch], eax
loc_7e7463:
push 1
push ebx
call near ptr sub_7e1410
add esp, 8
cmp eax, 1
je short loc_7e74b1
test eax, eax
je short loc_7e7490
mov eax, dword ptr [esi + 08Ch]
test eax, eax
jne short loc_7e7486
mov eax, offset aDecompressio_0
loc_7e7486:
push eax
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e7490:
mov eax, dword ptr [esi + 084h]
test eax, eax
jne near ptr loc_7e72b9
push offset aExtraCompresse
push esi
call near ptr sub_7d34f0
add esp, 8
jmp near ptr loc_7e72b9
loc_7e74b1:
mov eax, dword ptr [esi + 084h]
test eax, eax
je short loc_7e74cc
mov eax, dword ptr [esi + 078h]
test eax, eax
jne short loc_7e74cc
mov eax, dword ptr [esi + 010Ch]
test eax, eax
je short loc_7e74da
loc_7e74cc:
push offset aExtraCompresse
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e74da:
mov ecx, dword ptr [esi + 068h]
mov eax, dword ptr [esi + 06Ch]
or ecx, 8
or al, 020h
mov dword ptr [esi + 068h], ecx
mov dword ptr [esi + 06Ch], eax
mov dword ptr [esi + 084h], 0
loc_7e74f5:
mov eax, dword ptr [esi + 010Ch]
test eax, eax
jne short loc_7e7506
mov eax, dword ptr [esi + 078h]
test eax, eax
je short loc_7e7514
loc_7e7506:
push offset aExtraCompressi
push esi
call near ptr sub_7d34f0
add esp, 8
loc_7e7514:
lea eax, [esi + 074h]
push eax
call near ptr sub_7e11e0
mov eax, dword ptr [esi + 068h]
add esp, 4
or al, 8
mov dword ptr [esi + 068h], eax
loc_7e7528:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
.text ends
end
