.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern _ZN16CAEAudioHardware16SetChannelVolumeEstfh:near
extern _ZN16CAEAudioHardware19GetChannelPlayTimesEsPs:near
extern _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf:near
extern _ZN16CAEAudioHardware7ServiceEv:near
extern _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer21GetIsSlowMotionActiveEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CTimer31m_snTimeInMillisecondsPauseModeE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CAESound11SetPositionE7CVector:near
extern __ftol2:near
extern dummy_4D8E90:near
extern dummy_4D8EB0:near
extern fOne:byte
extern fZero:byte
extern sub_4d7e40:near
extern sub_4d86b0:near
extern sub_4d88e0:near
extern sub_4d8920:near
extern sub_4efa10:near
extern sub_4eff50:near
extern unk_858c58:byte
extern unk_8cba6c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
public _ZN15CAESoundManager7ServiceEv
public loc_4f0030
public loc_4f0047
public loc_4f0081
public loc_4f008d
public loc_4f00a0
public loc_4f00c5
public loc_4f00d5
public loc_4f00e2
public loc_4f0124
public loc_4f0162
public loc_4f0180
public loc_4f01cc
public loc_4f01d7
public loc_4f01f0
public loc_4f022f
public loc_4f0260
public loc_4f0276
public loc_4f0299
public loc_4f02b4
public loc_4f02cc
public loc_4f02da
public loc_4f0302
public loc_4f031b
public loc_4f0326
public loc_4f0330
public loc_4f0369
public loc_4f036c
public loc_4f038b
public loc_4f0391
public loc_4f03be
public loc_4f03d0
public loc_4f03d8
public loc_4f03f0
public loc_4f0404
public loc_4f0412
public loc_4f041f
public loc_4f0440
public loc_4f046b
public loc_4f047a
public loc_4f0485
public loc_4f04a1
public loc_4f04d6
public loc_4f04e6
public loc_4f04f3
public loc_4f0521
public loc_4f0529
public loc_4f0542
public loc_4f055a
public loc_4f056a
public loc_4f0590
public loc_4f05b5
public loc_4f05c6
public loc_4f05de
public loc_4f060d
public loc_4f0624
public loc_4f0640
public loc_4f0668
public loc_4f067f
public loc_4f06bc
public loc_4f06e6
public loc_4f0718
public loc_4f071e
public loc_4f0739
public loc_4f073b
public loc_4f0832
public loc_4f0846
public loc_4f0877
public loc_4f087b
public loc_4f0892
public loc_4f08a0
public loc_4f0917
public loc_4f0941
public loc_4f0973
public loc_4f0979
public loc_4f098e
public loc_4f09be
public loc_4f09e8
public loc_4f0a1a
public loc_4f0a20
public loc_4f0a32
public loc_4f0a53
public loc_4f0a77
public loc_4f0a8b
public loc_4f0aa4
public loc_4f0ab3
public loc_4f0ac5
public loc_4f0af6
public loc_4f0afc
public loc_4f0b01
.text segment byte public use32 'CODE'
_ZN15CAESoundManager7ServiceEv:
sub esp, 028h
push ebx
push ebp
push esi
mov esi, ecx
xor ecx, ecx
cmp word ptr [esi], cx
push edi
mov dword ptr [esp + 02Ch], 03F800000h
mov dword ptr [esp + 030h], 0
mov dword ptr [esp + 034h], 0
jbe short loc_4f0047
xor eax, eax
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4f0030:
mov edx, dword ptr [esi + 087FCh]
inc ecx
mov word ptr [edx + eax*2], 0FFFFh
movzx edx, word ptr [esi]
movsx eax, cx
cmp eax, edx
jl short loc_4f0030
loc_4f0047:
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne short loc_4f00a0
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne short loc_4f00a0
mov al, byte ptr [esi + 08CB5h]
test al, al
jne short loc_4f00a0
mov al, byte ptr [esi + 08CB4h]
test al, al
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jne short loc_4f0081
xor eax, eax
mov ax, cx
sub ax, word ptr [esi + 08CB0h]
jmp short loc_4f008d
loc_4f0081:
xor eax, eax
mov ax, cx
sub ax, word ptr [esi + 08CB8h]
loc_4f008d:
mov dword ptr [esp + 010h], eax
mov dword ptr [esi + 08CB0h], ecx
mov byte ptr [esi + 08CB4h], 0
jmp short loc_4f00e2
loc_4f00a0:
mov cl, byte ptr [esi + 08CB4h]
test cl, cl
mov eax, dword ptr ds:[_ZN6CTimer31m_snTimeInMillisecondsPauseModeE]
jne short loc_4f00c5
mov ecx, dword ptr [esi + 08CB0h]
mov dword ptr [esi + 08CB8h], ecx
mov dword ptr [esp + 010h], 0
jmp short loc_4f00d5
loc_4f00c5:
xor ecx, ecx
mov cx, ax
sub cx, word ptr [esi + 08CB0h]
mov dword ptr [esp + 010h], ecx
loc_4f00d5:
mov dword ptr [esi + 08CB0h], eax
mov byte ptr [esi + 08CB4h], 1
loc_4f00e2:
mov edx, dword ptr [esi + 087F8h]
xor eax, eax
mov ax, word ptr [esi + 2]
push edx
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware19GetChannelPlayTimesEsPs
lea ebx, [esi + 08800h]
push ebx
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8E90
lea ecx, [esi + 08A58h]
push ecx
mov ecx, offset AEAudioHardware
call near ptr dummy_4D8EB0
lea edi, [esi + 05Ah]
mov ebp, 012Ch
loc_4f0124:
cmp word ptr [edi + 2], 0
je short loc_4f0162
cmp word ptr [edi + 4], 0
je short loc_4f0162
test byte ptr [edi], 020h
je short loc_4f0162
and byte ptr [edi], 0DFh
cmp word ptr [edi + 8], 0
jne short loc_4f0162
movsx eax, word ptr [edi + 6]
movsx edx, word ptr [ebx]
imul edx, eax
mov dword ptr [esp + 018h], edx
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c58]
call near ptr __ftol2
mov word ptr [edi + 6], ax
loc_4f0162:
add ebx, 2
add edi, 074h
dec ebp
jne short loc_4f0124
xor edi, edi
cmp word ptr [esi], di
jbe short loc_4f01d7
xor eax, eax
jmp short loc_4f0180
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f0180:
mov ecx, dword ptr [esi + 087F4h]
mov cx, word ptr [ecx + eax*2]
cmp cx, -1
je short loc_4f01cc
mov edx, dword ptr [esi + 087F8h]
mov dx, word ptr [edx + eax*2]
movsx ecx, cx
imul ecx, ecx, 074h
mov word ptr [ecx + esi*1 + 060h], dx
mov ecx, dword ptr [esi + 087F4h]
movsx edx, word ptr [ecx + eax*2]
imul edx, edx, 074h
cmp word ptr [edx + esi*1 + 06Ch], 0
je short loc_4f01cc
xor eax, eax
mov ax, word ptr [esi + 2]
push edi
mov ecx, offset AEAudioHardware
push eax
call near ptr sub_4d88e0
loc_4f01cc:
movzx ecx, word ptr [esi]
inc edi
movsx eax, di
cmp eax, ecx
jl short loc_4f0180
loc_4f01d7:
lea eax, [esi + 08800h]
mov dword ptr [esp + 014h], eax
lea edi, [esi + 060h]
mov dword ptr [esp + 018h], 012Ch
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4f01f0:
cmp word ptr [edi - 4], 0
je near ptr loc_4f02da
cmp word ptr [edi - 2], 0
je near ptr loc_4f02da
mov cl, byte ptr [edi - 8]
test cl, cl
jne near ptr loc_4f02da
mov cl, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test cl, cl
jne short loc_4f022f
mov cl, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test cl, cl
jne short loc_4f022f
mov cl, byte ptr [esi + 08CB5h]
test cl, cl
je short loc_4f0276
loc_4f022f:
test byte ptr [edi - 6], 010h
jne short loc_4f0276
cmp word ptr [edi + 2], 0
mov eax, dword ptr [esp + 014h]
mov bx, word ptr [eax]
mov bp, word ptr [eax + 0258h]
mov word ptr [edi + 014h], bx
jne near ptr loc_4f02da
cmp word ptr [edi + 0Ch], 0
je short loc_4f0260
mov word ptr [edi], 0FFFFh
jmp short loc_4f02da
loc_4f0260:
fld dword ptr [edi + 8]
movsx edx, word ptr [edi]
fmul dword ptr ds:[fZero]
mov dword ptr [esp + 01Ch], edx
fiadd dword ptr [esp + 01Ch]
jmp short loc_4f02b4
loc_4f0276:
cmp word ptr [edi + 2], 0
mov bx, word ptr [eax]
mov bp, word ptr [eax + 0258h]
mov word ptr [edi + 014h], bx
jne short loc_4f02da
cmp word ptr [edi + 0Ch], 0
je short loc_4f0299
mov word ptr [edi], 0FFFFh
jmp short loc_4f02da
loc_4f0299:
movsx edx, word ptr [esp + 010h]
movsx eax, word ptr [edi]
mov dword ptr [esp + 01Ch], edx
fild dword ptr [esp + 01Ch]
mov dword ptr [esp + 01Ch], eax
fmul dword ptr [edi + 8]
fiadd dword ptr [esp + 01Ch]
loc_4f02b4:
call near ptr __ftol2
cmp ax, bx
mov word ptr [edi], ax
jl short loc_4f02da
cmp bp, -1
jne short loc_4f02cc
mov word ptr [edi], bp
jmp short loc_4f02da
loc_4f02cc:
movsx eax, ax
movsx ecx, bx
cdq
idiv ecx
add edx, ebp
mov word ptr [edi], dx
loc_4f02da:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
add eax, 2
add edi, 074h
dec ecx
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
jne near ptr loc_4f01f0
xor ebp, ebp
xor ecx, ecx
cmp word ptr [esi], bp
jbe short loc_4f0326
xor eax, eax
loc_4f0302:
mov edx, dword ptr [esi + 087F8h]
cmp word ptr [edx + eax*2], -1
jne short loc_4f031b
mov edx, dword ptr [esi + 087F4h]
mov word ptr [edx + eax*2], 0FFFFh
loc_4f031b:
movzx edx, word ptr [esi]
inc ecx
movsx eax, cx
cmp eax, edx
jl short loc_4f0302
loc_4f0326:
lea edi, [esi + 0Ch]
mov ebx, 012Ch
mov edi, edi
loc_4f0330:
cmp word ptr [edi + 050h], bp
je near ptr loc_4f03d8
mov al, byte ptr [edi + 04Ch]
test al, al
jne near ptr loc_4f03d8
cmp word ptr [edi + 054h], -1
jne near ptr loc_4f03d8
mov al, byte ptr [edi + 04Eh]
test al, al
jns short loc_4f0391
mov eax, dword ptr [edi]
cmp eax, ebp
je short loc_4f038b
mov ecx, dword ptr [eax + 014h]
cmp ecx, ebp
je short loc_4f0369
lea eax, [ecx + 030h]
jmp short loc_4f036c
loc_4f0369:
add eax, 4
loc_4f036c:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
lea ecx, [edi - 8]
call near ptr _ZN8CAESound11SetPositionE7CVector
jmp short loc_4f0391
loc_4f038b:
mov word ptr [edi + 060h], 1
loc_4f0391:
test byte ptr [edi + 04Eh], 4
je short loc_4f03be
mov ecx, dword ptr [edi - 4]
cmp ecx, ebp
je short loc_4f03be
mov edx, dword ptr [ecx]
push -1
lea eax, [edi - 8]
push eax
call dword ptr [edx]
fld dword ptr [edi + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4f03be
mov ecx, dword ptr [edi + 014h]
mov dword ptr [edi + 05Ch], ecx
loc_4f03be:
mov ecx, dword ptr [edi]
cmp ecx, ebp
mov word ptr [edi + 050h], bp
je short loc_4f03d0
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [edi], ebp
loc_4f03d0:
mov word ptr [edi + 056h], bp
mov word ptr [edi + 054h], bp
loc_4f03d8:
add edi, 074h
dec ebx
jne near ptr loc_4f0330
lea edi, [esi + 060h]
mov ebx, 012Ch
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4f03f0:
cmp word ptr [edi - 4], bp
je short loc_4f0404
xor edx, edx
mov dx, word ptr [edi]
lea ecx, [edi - 05Ch]
push edx
call near ptr sub_4eff50
loc_4f0404:
add edi, 074h
dec ebx
jne short loc_4f03f0
lea edi, [esi + 4]
mov ebx, 012Ch
loc_4f0412:
cmp word ptr [edi + 058h], bp
je short loc_4f041f
mov ecx, edi
call near ptr sub_4efa10
loc_4f041f:
add edi, 074h
dec ebx
jne short loc_4f0412
xor edx, edx
xor ecx, ecx
cmp word ptr [esi], bp
mov dword ptr [esp + 014h], edx
jbe short loc_4f047a
xor eax, eax
jmp short loc_4f0440
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f0440:
mov edi, dword ptr [esi + 087F4h]
mov ax, word ptr [edi + eax*2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_4f046b
movsx edi, ax
imul edi, edi, 074h
test byte ptr [edi + esi*1 + 05Ah], 2
je short loc_4f046b
mov ebx, dword ptr [esi + 087FCh]
movsx edi, dx
mov word ptr [ebx + edi*2], ax
inc edx
loc_4f046b:
movzx edi, word ptr [esi]
inc ecx
movsx eax, cx
cmp eax, edi
jl short loc_4f0440
mov dword ptr [esp + 014h], edx
loc_4f047a:
mov dword ptr [esp + 010h], 0
lea ebp, [esi + 062h]
loc_4f0485:
cmp word ptr [ebp - 6], 0
je near ptr loc_4f056a
cmp word ptr [ebp], 0
je short loc_4f04a1
test byte ptr [ebp - 8], 2
jne near ptr loc_4f056a
loc_4f04a1:
mov al, byte ptr [ebp - 0Ah]
test al, al
jne near ptr loc_4f056a
movzx ebx, byte ptr [ebp - 8]
fld dword ptr [ebp + 2]
mov edi, dword ptr [esp + 014h]
xor eax, eax
mov ax, word ptr [esi]
shr ebx, 3
and ebx, 1
fstp dword ptr [esp + 01Ch]
dec eax
cmp ax, di
mov dword ptr [esp + 018h], eax
jl short loc_4f04e6
mov ecx, dword ptr [esi + 087FCh]
loc_4f04d6:
movsx edx, ax
cmp word ptr [ecx + edx*2], -1
jne short loc_4f04e6
dec eax
cmp ax, di
jge short loc_4f04d6
loc_4f04e6:
cmp ax, di
mov edx, eax
jl short loc_4f0529
mov edi, dword ptr [esi + 087FCh]
loc_4f04f3:
movsx eax, dx
movsx ecx, word ptr [edi + eax*2]
imul ecx, ecx, 074h
fld dword ptr [ecx + esi*1 + 064h]
fld dword ptr [esp + 01Ch]
lea eax, [ecx + esi*1]
movzx ecx, byte ptr [eax + 05Ah]
shr ecx, 3
fcomp st(1)
and ecx, 1
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_4f0521
db 03Ah,0D9h ; cmp bl, cl
jbe short loc_4f0529
loc_4f0521:
dec edx
cmp dx, word ptr [esp + 014h]
jge short loc_4f04f3
loc_4f0529:
movsx edi, dx
movzx edx, word ptr [esi]
dec edx
cmp edi, edx
je short loc_4f056a
mov ecx, dword ptr [esp + 018h]
movsx eax, cx
lea edx, [edi + 1]
cmp eax, edx
jle short loc_4f055a
loc_4f0542:
mov ebx, dword ptr [esi + 087FCh]
lea eax, [ebx + eax*2]
mov bx, word ptr [eax - 2]
dec ecx
mov word ptr [eax], bx
movsx eax, cx
cmp eax, edx
jg short loc_4f0542
loc_4f055a:
mov eax, dword ptr [esi + 087FCh]
mov cx, word ptr [esp + 010h]
mov word ptr [eax + edi*2 + 2], cx
loc_4f056a:
mov eax, dword ptr [esp + 010h]
inc eax
add ebp, 074h
cmp ax, 012Ch
mov dword ptr [esp + 010h], eax
jl near ptr loc_4f0485
xor ebx, ebx
cmp word ptr [esi], bx
mov dword ptr [esp + 010h], ebx
jbe near ptr loc_4f0624
nop
loc_4f0590:
mov edx, dword ptr [esi + 087F4h]
mov dx, word ptr [edx + ebx*2]
cmp dx, -1
je near ptr loc_4f060d
movzx eax, word ptr [esi]
xor ecx, ecx
test eax, eax
jle short loc_4f05c6
mov edi, dword ptr [esi + 087FCh]
xor eax, eax
loc_4f05b5:
cmp dx, word ptr [edi + eax*2]
je short loc_4f05c6
movzx ebp, word ptr [esi]
inc ecx
movsx eax, cx
cmp eax, ebp
jl short loc_4f05b5
loc_4f05c6:
movsx eax, cx
movzx ecx, word ptr [esi]
cmp eax, ecx
je short loc_4f05de
mov ecx, dword ptr [esi + 087FCh]
mov word ptr [ecx + eax*2], 0FFFFh
jmp short loc_4f060d
loc_4f05de:
mov ecx, dword ptr [esp + 010h]
movsx edx, dx
imul edx, edx, 074h
mov word ptr [edx + esi*1 + 062h], 0
mov eax, dword ptr [esi + 087F4h]
xor edx, edx
mov word ptr [eax + ebx*2], 0FFFFh
mov dx, word ptr [esi + 2]
push ecx
mov ecx, offset AEAudioHardware
push edx
call near ptr sub_4d88e0
loc_4f060d:
mov eax, dword ptr [esp + 010h]
inc eax
movsx ebx, ax
mov dword ptr [esp + 010h], eax
movzx eax, word ptr [esi]
cmp ebx, eax
jl near ptr loc_4f0590
loc_4f0624:
xor ecx, ecx
xor ebp, ebp
cmp word ptr [esi], cx
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 010h], ecx
jbe near ptr loc_4f0892
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4f0640:
mov edx, dword ptr [esi + 087FCh]
mov di, word ptr [edx + ecx*2]
cmp di, -1
je near ptr loc_4f087b
movzx edx, word ptr [esi]
movsx eax, bp
cmp eax, edx
jge near ptr loc_4f087b
mov edx, dword ptr [esi + 087F4h]
loc_4f0668:
cmp word ptr [edx + eax*2], -1
je short loc_4f067f
movzx ebx, word ptr [esi]
inc ebp
movsx eax, bp
cmp eax, ebx
jl short loc_4f0668
jmp near ptr loc_4f0877
loc_4f067f:
movsx eax, bp
mov word ptr [edx + eax*2], di
mov edx, dword ptr [esi + 087FCh]
movsx eax, word ptr [edx + ecx*2]
imul eax, eax, 074h
mov ebx, 1
mov word ptr [eax + esi*1 + 062h], bx
mov edx, dword ptr [esi + 087FCh]
movsx eax, word ptr [edx + ecx*2]
imul eax, eax, 074h
lea edi, [eax + esi*1 + 4]
test byte ptr [edi + 056h], bl
mov dword ptr [esp + 014h], ebp
je short loc_4f06bc
fld dword ptr [edi + 064h]
jmp short loc_4f06e6
loc_4f06bc:
fld dword ptr [edi + 050h]
mov edx, dword ptr [edi + 044h]
push ecx
mov ecx, dword ptr [edi + 040h]
fstp dword ptr [esp]
fld dword ptr [edi + 048h]
push ecx
push edx
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi + 04Ch]
fstp dword ptr [esp]
call near ptr sub_4d7e40
fmul dword ptr [edi + 064h]
add esp, 014h
loc_4f06e6:
test byte ptr [edi + 056h], 010h
fstp dword ptr [esp + 018h]
jne short loc_4f0718
call near ptr _ZN6CTimer21GetIsSlowMotionActiveEv
test al, al
je short loc_4f0718
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 02Eh
je short loc_4f0718
fld dword ptr ds:[unk_8cba6c]
jmp short loc_4f071e
loc_4f0718:
fld dword ptr ds:[fOne]
loc_4f071e:
fmul dword ptr [esp + 018h]
xor eax, eax
mov ax, word ptr [edi + 056h]
fstp dword ptr [esp + 028h]
mov ebp, eax
and ebp, ebx
test bp, bp
je short loc_4f0739
test al, 010h
jne short loc_4f073b
loc_4f0739:
xor ebx, ebx
loc_4f073b:
xor ecx, ecx
fld dword ptr [edi + 01Ch]
test bp, bp
setne cl
mov edx, eax
shr edx, 8
and edx, 1
mov dword ptr [esp + 018h], edx
mov edx, eax
shr edx, 9
mov dword ptr [esp + 024h], ecx
movzx ecx, al
shr ecx, 5
and edx, 1
and ecx, 1
mov dword ptr [esp + 01Ch], edx
mov edx, eax
mov ebp, eax
mov dword ptr [esp + 020h], ecx
movzx ecx, al
shr eax, 0Ch
and eax, 1
shr edx, 0Ah
shl ebx, 9
shl eax, 8
or ebx, eax
shr ebp, 0Bh
and edx, 1
and ebp, 1
shl edx, 6
shl ebp, 7
or ebx, ebp
mov ebp, dword ptr [esp + 024h]
or ebx, edx
mov edx, dword ptr [esp + 01Ch]
shr ecx, 6
lea eax, [edx + edx*1]
mov edx, dword ptr [esp + 018h]
or ebx, eax
and ecx, 1
push ecx
lea eax, [edx*4]
or ebx, eax
shl ecx, 4
or ebx, ecx
mov ecx, dword ptr [esp + 024h]
lea edx, [ecx*8]
xor eax, eax
mov ax, word ptr [edi + 05Ch]
or ebx, edx
xor ecx, ecx
mov cx, word ptr [edi]
or ebx, ebp
mov ebp, dword ptr [esp + 018h]
xor edx, edx
mov dx, word ptr [edi + 2]
fstp dword ptr [esp]
push ebx
push eax
xor eax, eax
mov ax, word ptr [esi + 2]
push ecx
mov ecx, offset AEAudioHardware
push edx
push ebp
push eax
call near ptr sub_4d86b0
fld dword ptr [edi + 060h]
push 0
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 2]
fstp dword ptr [esp]
push ebp
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
mov al, byte ptr [edi + 056h]
add edi, 024h
test al, 1
jne short loc_4f0832
lea edx, [esp + 02Ch]
push edi
push edx
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
add esp, 8
jmp short loc_4f0846
loc_4f0832:
mov eax, dword ptr [edi]
mov dword ptr [esp + 02Ch], eax
mov ecx, dword ptr [edi + 4]
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [edi + 8]
mov dword ptr [esp + 034h], edx
loc_4f0846:
xor ecx, ecx
mov cx, word ptr [esi + 2]
push 0
lea eax, [esp + 030h]
push eax
push ebp
push ecx
mov ecx, offset AEAudioHardware
call near ptr sub_4d8920
mov edx, dword ptr [esp + 028h]
xor eax, eax
mov ax, word ptr [esi + 2]
push edx
push ebp
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf
inc ebp
loc_4f0877:
mov dword ptr [esp + 014h], ebp
loc_4f087b:
mov eax, dword ptr [esp + 010h]
movzx edx, word ptr [esi]
inc eax
movsx ecx, ax
cmp ecx, edx
mov dword ptr [esp + 010h], eax
jl near ptr loc_4f0640
loc_4f0892:
xor ebp, ebp
cmp word ptr [esi], bp
jbe near ptr loc_4f0ab3
xor eax, eax
nop
loc_4f08a0:
mov ecx, dword ptr [esi + 087F4h]
mov ax, word ptr [ecx + eax*2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_4f0aa4
movsx edx, ax
imul edx, edx, 074h
cmp word ptr [edx + esi*1 + 05Ch], 0
lea edi, [edx + esi*1]
je near ptr loc_4f0aa4
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
jne near ptr loc_4f098e
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne near ptr loc_4f098e
mov al, byte ptr [esi + 08CB5h]
test al, al
jne near ptr loc_4f098e
fld dword ptr [edi + 064h]
xor eax, eax
mov ax, word ptr [esi + 2]
push 0
push ecx
fstp dword ptr [esp]
push ebp
mov ecx, offset AEAudioHardware
push eax
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
test byte ptr [edi + 05Ah], 1
je short loc_4f0917
fld dword ptr [edi + 068h]
jmp short loc_4f0941
loc_4f0917:
fld dword ptr [edi + 054h]
mov edx, dword ptr [edi + 048h]
push ecx
mov ecx, dword ptr [edi + 044h]
fstp dword ptr [esp]
fld dword ptr [edi + 04Ch]
push ecx
push edx
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi + 050h]
fstp dword ptr [esp]
call near ptr sub_4d7e40
fmul dword ptr [edi + 068h]
add esp, 014h
loc_4f0941:
test byte ptr [edi + 05Ah], 010h
fstp dword ptr [esp + 018h]
jne short loc_4f0973
call near ptr _ZN6CTimer21GetIsSlowMotionActiveEv
test al, al
je short loc_4f0973
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 02Eh
je short loc_4f0973
fld dword ptr ds:[unk_8cba6c]
jmp short loc_4f0979
loc_4f0973:
fld dword ptr ds:[fOne]
loc_4f0979:
fmul dword ptr [esp + 018h]
push ecx
xor ecx, ecx
mov cx, word ptr [esi + 2]
fstp dword ptr [esp]
push ebp
push ecx
jmp near ptr loc_4f0a53
loc_4f098e:
test byte ptr [edi + 05Ah], 010h
push 0
je near ptr loc_4f0a32
fld dword ptr [edi + 064h]
xor edx, edx
mov dx, word ptr [esi + 2]
push ecx
fstp dword ptr [esp]
push ebp
mov ecx, offset AEAudioHardware
push edx
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
test byte ptr [edi + 05Ah], 1
je short loc_4f09be
fld dword ptr [edi + 068h]
jmp short loc_4f09e8
loc_4f09be:
fld dword ptr [edi + 054h]
mov eax, dword ptr [edi + 044h]
push ecx
mov ecx, dword ptr [edi + 048h]
fstp dword ptr [esp]
fld dword ptr [edi + 04Ch]
push eax
push ecx
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi + 050h]
fstp dword ptr [esp]
call near ptr sub_4d7e40
fmul dword ptr [edi + 068h]
add esp, 014h
loc_4f09e8:
test byte ptr [edi + 05Ah], 010h
fstp dword ptr [esp + 018h]
jne short loc_4f0a1a
call near ptr _ZN6CTimer21GetIsSlowMotionActiveEv
test al, al
je short loc_4f0a1a
movzx edx, byte ptr ds:[unk_b6f081]
imul edx, edx, 0238h
cmp word ptr [edx + unk_b6f1a8], 02Eh
je short loc_4f0a1a
fld dword ptr ds:[unk_8cba6c]
jmp short loc_4f0a20
loc_4f0a1a:
fld dword ptr ds:[fOne]
loc_4f0a20:
fmul dword ptr [esp + 018h]
xor eax, eax
mov ax, word ptr [esi + 2]
push ecx
fstp dword ptr [esp]
push ebp
push eax
jmp short loc_4f0a53
loc_4f0a32:
xor ecx, ecx
mov cx, word ptr [esi + 2]
push 0C2C80000h
push ebp
push ecx
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware16SetChannelVolumeEstfh
xor edx, edx
mov dx, word ptr [esi + 2]
push 0
push ebp
push edx
loc_4f0a53:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware32SetChannelFrequencyScalingFactorEstf
mov al, byte ptr [edi + 05Ah]
add edi, 028h
test al, 1
jne short loc_4f0a77
lea eax, [esp + 02Ch]
push edi
push eax
call near ptr _ZN19CAEAudioEnvironment27GetPositionRelativeToCameraEP7CVectorS1_
add esp, 8
jmp short loc_4f0a8b
loc_4f0a77:
mov ecx, dword ptr [edi]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [edi + 8]
mov dword ptr [esp + 034h], eax
loc_4f0a8b:
xor edx, edx
mov dx, word ptr [esi + 2]
push 0
lea ecx, [esp + 030h]
push ecx
push ebp
mov ecx, offset AEAudioHardware
push edx
call near ptr sub_4d8920
loc_4f0aa4:
movzx ecx, word ptr [esi]
inc ebp
movsx eax, bp
cmp eax, ecx
jl near ptr loc_4f08a0
loc_4f0ab3:
mov ecx, offset AEAudioHardware
call near ptr _ZN16CAEAudioHardware7ServiceEv
lea eax, [esi + 05Eh]
mov edx, 012Ch
loc_4f0ac5:
cmp word ptr [eax - 2], 0
je short loc_4f0b01
mov cl, byte ptr [eax - 6]
test cl, cl
mov word ptr [eax], 1
jle short loc_4f0b01
mov bl, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test bl, bl
jne short loc_4f0af6
mov bl, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test bl, bl
jne short loc_4f0af6
mov bl, byte ptr [esi + 08CB5h]
test bl, bl
je short loc_4f0afc
loc_4f0af6:
test byte ptr [eax - 4], 010h
je short loc_4f0b01
loc_4f0afc:
dec cl
mov byte ptr [eax - 6], cl
loc_4f0b01:
add eax, 074h
dec edx
jne short loc_4f0ac5
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h
.text ends
end
