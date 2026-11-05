.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CAnimBlendSequence@@QAE@XZ:near
extern CAnimBlendSequence__setName:near
extern CAnimBlendSequence__setNumFrames:near
extern CIfpAnimations__setName:near
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager16ms_numAnimationsE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager18GetFirstAssocGroupEPKc:near
extern _ZN18CAnimBlendSequenceD2Ev:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _Znwj:near
extern __ftol2:near
extern __vector_constructor:near
extern _eh_handler_4d47f0:near
extern _ifpFilesAllocated:byte
extern aAnp2:byte
extern aAnp3:byte
extern aKr00:byte
extern aKrt0:byte
extern aKrts:byte
extern dummy_4D0C70:near
extern strncmp:near
extern strncpy:near
extern sub_4cf2f0:near
extern sub_4cf4e0:near
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858bf8:byte
extern unk_85c6d8:byte
public _ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc
public loc_4d4870
public loc_4d4898
public loc_4d490c
public loc_4d4925
public loc_4d4963
public loc_4d498b
public loc_4d49e2
public loc_4d49fe
public loc_4d4a0a
public loc_4d4a42
public loc_4d4a6e
public loc_4d4ae2
public loc_4d4ae4
public loc_4d4b10
public loc_4d4b3e
public loc_4d4b70
public loc_4d4bbe
public loc_4d4c19
public loc_4d4c44
public loc_4d4c67
public loc_4d4c6e
public loc_4d4c93
public loc_4d4d17
public loc_4d4db5
public loc_4d4dc6
public loc_4d4dca
public loc_4d4e13
public loc_4d4ea4
public loc_4d4f46
public loc_4d4f60
public loc_4d4f71
public loc_4d4f75
public loc_4d4fcd
public loc_4d5044
public loc_4d50a0
public loc_4d50b1
public loc_4d50b5
public loc_4d50d9
public loc_4d50dc
public loc_4d5121
public loc_4d513b
public loc_4d5155
public loc_4d5172
public loc_4d5194
public loc_4d520a
public loc_4d5221
public loc_4d5260
public loc_4d52e1
public loc_4d5349
public loc_4d534b
public loc_4d5382
public loc_4d5409
public loc_4d5411
public loc_4d5422
public loc_4d546e
public loc_4d54b1
public loc_4d54f5
public loc_4d552f
public def_4D541B
public loc_4d553d
public loc_4d5561
public loc_4d557c
public loc_4d5591
public loc_4d55a2
public jpt_4D541B
.text segment byte public use32 'CODE'
_ZN12CAnimManager12LoadAnimFileEP8RwStreambPA32_Kc:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_4d47f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0228h
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
push edi
push 8
lea eax, [esp + 05Ch]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea ecx, [esp + 068h]
push offset aAnp2
push ecx
call near ptr strncmp
add esp, 018h
test eax, eax
je near ptr loc_4d5172
push 4
lea edx, [esp + 05Ch]
push offset aAnp3
push edx
call near ptr strncmp
add esp, 0Ch
test eax, eax
je near ptr loc_4d5172
mov eax, dword ptr [esp + 05Ch]
and eax, 3
je short loc_4d4870
mov ecx, 4
sub ecx, eax
add dword ptr [esp + 05Ch], ecx
loc_4d4870:
push 8
lea edx, [esp + 024h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 030h]
mov ecx, eax
add esp, 0Ch
and ecx, 3
je short loc_4d4898
mov edx, 4
sub edx, ecx
add eax, edx
mov dword ptr [esp + 024h], eax
loc_4d4898:
push eax
lea eax, [esp + 0134h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
lea ecx, [esp + 0140h]
push ecx
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov esi, eax
add esp, 010h
test esi, esi
mov dword ptr [esp + 038h], esi
jne short loc_4d490c
mov eax, dword ptr ds:[_ifpFilesAllocated]
mov esi, eax
shl esi, 5
push 010h
lea edx, [esp + 0138h]
add esi, offset _ZN12CAnimManager14ms_aAnimBlocksE
push edx
inc eax
push esi
mov dword ptr [esp + 044h], esi
mov dword ptr ds:[_ifpFilesAllocated], eax
call near ptr strncpy
mov eax, dword ptr [esp + 013Ch]
mov ecx, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
push esi
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], ecx
call near ptr _ZN12CAnimManager18GetFirstAssocGroupEPKc
add esp, 010h
mov dword ptr [esi + 01Ch], eax
jmp short loc_4d4925
loc_4d490c:
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_4d4925
mov edx, dword ptr [esp + 0130h]
mov dword ptr [esi + 018h], edx
mov eax, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
mov dword ptr [esi + 014h], eax
loc_4d4925:
mov eax, dword ptr [esi + 018h]
test eax, eax
mov ecx, dword ptr [esi + 014h]
mov byte ptr [esi + 010h], 1
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 048h], 0
db 0Fh,08Eh,04Eh,0Ch,00h,00h ; jle 0x4d5591
mov eax, dword ptr [esp + 038h]
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
sar eax, 5
mov dword ptr [esp + 054h], eax
mov eax, ecx
lea edx, [eax + eax*2]
lea eax, [edx*8 + _ZN12CAnimManager14ms_aAnimationsE]
mov dword ptr [esp + 04Ch], eax
loc_4d4963:
push 8
lea ecx, [esp + 024h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 030h]
mov ecx, eax
add esp, 0Ch
and ecx, 3
je short loc_4d498b
mov edx, 4
sub edx, ecx
add eax, edx
mov dword ptr [esp + 024h], eax
loc_4d498b:
push eax
lea eax, [esp + 0134h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 058h]
add esp, 0Ch
inc ecx
mov dword ptr [esp + 02Ch], ecx
mov edi, eax
lea ecx, [esp + 0130h]
add eax, 018h
push ecx
mov ecx, edi
mov dword ptr [esp + 034h], edi
mov dword ptr [esp + 050h], eax
call near ptr CIfpAnimations__setName
mov al, byte ptr [ebp + 0Ch]
mov edx, dword ptr [esp + 054h]
mov byte ptr [esp + 018h], al
mov eax, dword ptr [ebp + 010h]
test eax, eax
mov dword ptr [edi + 0Ch], edx
je short loc_4d4a0a
cmp byte ptr [eax], 0
je short loc_4d4a0a
mov esi, eax
loc_4d49e2:
mov ecx, dword ptr [edi]
push eax
mov dword ptr [esp + 020h], ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 020h]
add esp, 4
cmp eax, ecx
jne short loc_4d49fe
mov byte ptr [esp + 018h], 0
loc_4d49fe:
mov cl, byte ptr [esi + 020h]
add esi, 020h
test cl, cl
mov eax, esi
jne short loc_4d49e2
loc_4d4a0a:
mov dl, byte ptr [esp + 018h]
push 8
lea eax, [esp + 094h]
push eax
push ebx
mov byte ptr [edi + 0Ah], dl
mov byte ptr [edi + 0Bh], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 0A0h]
add esp, 0Ch
and eax, 3
je short loc_4d4a42
mov ecx, 4
sub ecx, eax
add dword ptr [esp + 094h], ecx
loc_4d4a42:
push 8
lea edx, [esp + 024h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esp + 030h]
mov ecx, eax
add esp, 0Ch
and ecx, 3
je short loc_4d4a6e
mov edx, 4
sub edx, ecx
add eax, edx
mov dword ptr [esp + 024h], eax
loc_4d4a6e:
push eax
lea eax, [esp + 0134h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 03Ch]
add edx, eax
mov eax, dword ptr [esp + 013Ch]
mov dword ptr [esp + 01Ch], edx
mov edi, eax
lea edx, [eax + eax*2]
mov word ptr [ecx + 8], ax
mov esi, eax
lea eax, [edx*4 + 4]
push eax
mov dword ptr [esp + 02Ch], edi
call near ptr _Znwj
add esp, 010h
mov dword ptr [esp + 044h], eax
test eax, eax
mov dword ptr [esp + 023Ch], 1
je short loc_4d4ae2
push offset _ZN18CAnimBlendSequenceD2Ev
push offset ??0CAnimBlendSequence@@QAE@XZ
push esi
lea edi, [eax + 4]
push 0Ch
push edi
mov dword ptr [eax], esi
call near ptr __vector_constructor
mov eax, edi
mov edi, esi
jmp short loc_4d4ae4
loc_4d4ae2:
xor eax, eax
loc_4d4ae4:
test edi, edi
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esp + 023Ch], 0FFFFFFFFh
mov dword ptr [ecx + 4], eax
jle near ptr loc_4d513b
mov dword ptr [esp + 01Ch], edi
mov edi, dword ptr [esp + 018h]
mov dword ptr [esp + 040h], 0
mov edi, edi
loc_4d4b10:
push 8
lea edx, [esp + 024h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 01Ch]
add edx, eax
mov eax, dword ptr [esp + 030h]
add esp, 0Ch
and eax, 3
mov dword ptr [esp + 010h], edx
je short loc_4d4b3e
mov ecx, 4
sub ecx, eax
add dword ptr [esp + 024h], ecx
loc_4d4b3e:
push 8
lea edx, [esp + 024h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov esi, dword ptr [esp + 01Ch]
add esi, eax
mov eax, dword ptr [esp + 030h]
mov ecx, eax
add esp, 0Ch
and ecx, 3
mov dword ptr [esp + 010h], esi
je short loc_4d4b70
mov edx, 4
sub edx, ecx
add eax, edx
mov dword ptr [esp + 024h], eax
loc_4d4b70:
push eax
lea eax, [esp + 0134h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 04Ch]
add esi, eax
mov dword ptr [esp + 01Ch], esi
mov esi, dword ptr [ecx + 4]
add esi, edx
add esp, 0Ch
lea edx, [esp + 0130h]
push edx
mov ecx, esi
call near ptr CAnimBlendSequence__setName
cmp dword ptr [esp + 024h], 02Ch
jne short loc_4d4bbe
mov eax, dword ptr [esp + 0158h]
push eax
mov ecx, esi
call near ptr dummy_4D0C70
loc_4d4bbe:
mov eax, dword ptr [esp + 014Ch]
test eax, eax
je near ptr loc_4d5121
push 8
lea ecx, [esp + 024h]
push ecx
push ebx
mov byte ptr [esp + 01Bh], 0
mov byte ptr [esp + 023h], 0
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 01Ch]
push 4
lea edx, [esp + 030h]
add ecx, eax
push offset aKrts
push edx
mov dword ptr [esp + 028h], ecx
call near ptr strncmp
add esp, 018h
test eax, eax
jne short loc_4d4c19
push eax
mov eax, dword ptr [esp + 0150h]
push edi
push 1
mov byte ptr [esp + 01Bh], 1
push eax
jmp short loc_4d4c67
loc_4d4c19:
push 4
lea ecx, [esp + 024h]
push offset aKrt0
push ecx
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_4d4c44
mov edx, dword ptr [esp + 014Ch]
push eax
push edi
push 1
mov byte ptr [esp + 023h], 1
push edx
jmp short loc_4d4c67
loc_4d4c44:
push 4
lea eax, [esp + 024h]
push offset aKr00
push eax
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_4d4c6e
mov ecx, dword ptr [esp + 014Ch]
push eax
push edi
push eax
push ecx
loc_4d4c67:
mov ecx, esi
call near ptr CAnimBlendSequence__setNumFrames
loc_4d4c6e:
cmp word ptr [esi + 6], 0
mov dword ptr [esp + 050h], 0
jle near ptr loc_4d5121
xor edi, edi
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 044h], edi
mov dword ptr [esp + 03Ch], edi
mov dword ptr [esp + 034h], edi
loc_4d4c93:
mov al, byte ptr [esp + 0Fh]
test al, al
je near ptr loc_4d4e13
push 02Ch
lea edx, [esp + 0E8h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
fld dword ptr [esp + 0F4h]
fld dword ptr [esp + 0F8h]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 0FCh]
add ecx, eax
mov al, byte ptr [esp + 024h]
fst dword ptr [esp + 0138h]
fstp dword ptr [esp + 078h]
add esp, 0Ch
test al, al
fld dword ptr [esp + 0E4h]
fchs
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 060h]
fxch st(1)
fchs
fstp dword ptr [esp + 064h]
fchs
fstp dword ptr [esp + 068h]
je near ptr loc_4d4db5
mov al, byte ptr [esi + 4]
mov edi, dword ptr [esi + 8]
shr al, 1
test al, 1
mov eax, dword ptr [esp + 034h]
jne short loc_4d4d17
mov eax, dword ptr [esp + 03Ch]
loc_4d4d17:
fld dword ptr [esp + 060h]
add edi, eax
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
fld dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi], ax
call near ptr __ftol2
fld dword ptr [esp + 068h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi + 2], ax
call near ptr __ftol2
fld dword ptr [esp + 012Ch]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi + 4], ax
call near ptr __ftol2
mov word ptr [edi + 6], ax
fld dword ptr [esp + 0F4h]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi + 0Ah], ax
fld dword ptr [esp + 0F8h]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi + 0Ch], ax
fld dword ptr [esp + 0FCh]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi + 0Eh], ax
fld dword ptr [esp + 010Ch]
jmp near ptr loc_4d4f46
loc_4d4db5:
mov cl, byte ptr [esi + 4]
mov eax, dword ptr [esi + 8]
shr cl, 1
test cl, 1
je short loc_4d4dc6
add eax, edi
jmp short loc_4d4dca
loc_4d4dc6:
add eax, dword ptr [esp + 028h]
loc_4d4dca:
mov ecx, dword ptr [esp + 060h]
mov edx, eax
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 064h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 068h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr [edx + 0Ch], ecx
mov ecx, dword ptr [esp + 0F4h]
lea edx, [eax + 014h]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 0F8h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 0FCh]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 010Ch]
jmp near ptr loc_4d50d9
loc_4d4e13:
mov al, byte ptr [esp + 017h]
test al, al
je near ptr loc_4d4fcd
push 020h
lea eax, [esp + 09Ch]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
fld dword ptr [esp + 0A8h]
fld dword ptr [esp + 0ACh]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 0B0h]
add ecx, eax
mov al, byte ptr [esp + 024h]
fst dword ptr [esp + 0128h]
fstp dword ptr [esp + 098h]
add esp, 0Ch
test al, al
fld dword ptr [esp + 098h]
fchs
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 080h]
fxch st(1)
fchs
fstp dword ptr [esp + 084h]
fchs
fstp dword ptr [esp + 088h]
je near ptr loc_4d4f60
mov cl, byte ptr [esi + 4]
mov edi, dword ptr [esi + 8]
mov eax, dword ptr [esp + 034h]
shr cl, 1
test cl, 1
jne short loc_4d4ea4
mov eax, dword ptr [esp + 03Ch]
loc_4d4ea4:
fld dword ptr [esp + 080h]
add edi, eax
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
fld dword ptr [esp + 084h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi], ax
call near ptr __ftol2
fld dword ptr [esp + 088h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi + 2], ax
call near ptr __ftol2
fld dword ptr [esp + 011Ch]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi + 4], ax
call near ptr __ftol2
mov word ptr [edi + 6], ax
fld dword ptr [esp + 0A8h]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi + 0Ah], ax
fld dword ptr [esp + 0ACh]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi + 0Ch], ax
fld dword ptr [esp + 0B0h]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi + 0Eh], ax
fld dword ptr [esp + 0B4h]
loc_4d4f46:
fmul dword ptr ds:[unk_858b34]
fadd dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov word ptr [edi + 8], ax
jmp near ptr loc_4d50dc
loc_4d4f60:
mov dl, byte ptr [esi + 4]
mov eax, dword ptr [esi + 8]
shr dl, 1
test dl, 1
je short loc_4d4f71
add eax, edi
jmp short loc_4d4f75
loc_4d4f71:
add eax, dword ptr [esp + 028h]
loc_4d4f75:
mov edx, dword ptr [esp + 080h]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 0A8h]
lea ecx, [eax + 014h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0ACh]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0B0h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 0B4h]
mov dword ptr [eax + 010h], ecx
jmp near ptr loc_4d50dc
loc_4d4fcd:
push 014h
lea edx, [esp + 0D4h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
fld dword ptr [esp + 0E0h]
fld dword ptr [esp + 0E4h]
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [esp + 0E8h]
add ecx, eax
mov al, byte ptr [esp + 024h]
fst dword ptr [esp + 0D0h]
fstp dword ptr [esp + 088h]
add esp, 0Ch
test al, al
fld dword ptr [esp + 0D0h]
fchs
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 070h]
fxch st(1)
fchs
fstp dword ptr [esp + 074h]
fchs
fstp dword ptr [esp + 078h]
je short loc_4d50a0
mov al, byte ptr [esi + 4]
mov edi, dword ptr [esi + 8]
shr al, 1
test al, 1
mov eax, dword ptr [esp + 034h]
jne short loc_4d5044
mov eax, dword ptr [esp + 03Ch]
loc_4d5044:
fld dword ptr [esp + 070h]
add edi, eax
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
fld dword ptr [esp + 074h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi], ax
call near ptr __ftol2
fld dword ptr [esp + 078h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi + 2], ax
call near ptr __ftol2
fld dword ptr [esp + 0C4h]
fmul dword ptr ds:[unk_858bf8]
mov word ptr [edi + 4], ax
call near ptr __ftol2
mov word ptr [edi + 6], ax
fld dword ptr [esp + 0E0h]
jmp near ptr loc_4d4f46
loc_4d50a0:
mov cl, byte ptr [esi + 4]
mov eax, dword ptr [esi + 8]
shr cl, 1
test cl, 1
je short loc_4d50b1
add eax, edi
jmp short loc_4d50b5
loc_4d50b1:
add eax, dword ptr [esp + 028h]
loc_4d50b5:
mov ecx, dword ptr [esp + 070h]
mov edx, eax
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 078h]
mov dword ptr [edx + 8], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esp + 0E0h]
loc_4d50d9:
mov dword ptr [eax + 010h], edx
loc_4d50dc:
mov ecx, dword ptr [esp + 034h]
mov edi, dword ptr [esp + 03Ch]
mov eax, dword ptr [esp + 050h]
add ecx, 010h
mov dword ptr [esp + 034h], ecx
mov ecx, dword ptr [esp + 028h]
add edi, 0Ah
add ecx, 014h
mov dword ptr [esp + 03Ch], edi
mov edi, dword ptr [esp + 044h]
mov dword ptr [esp + 028h], ecx
movsx ecx, word ptr [esi + 6]
inc eax
add edi, 020h
cmp eax, ecx
mov dword ptr [esp + 050h], eax
mov dword ptr [esp + 044h], edi
jl near ptr loc_4d4c93
mov edi, dword ptr [esp + 018h]
loc_4d5121:
mov ecx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 01Ch]
add ecx, 0Ch
dec eax
mov dword ptr [esp + 040h], ecx
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_4d4b10
loc_4d513b:
mov al, byte ptr [esp + 018h]
test al, al
jne short loc_4d5155
mov esi, dword ptr [esp + 030h]
mov ecx, esi
call near ptr sub_4cf4e0
mov ecx, esi
call near ptr sub_4cf2f0
loc_4d5155:
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [edx + 018h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 048h], eax
jl near ptr loc_4d4963
db 0E9h,01Fh,04h,00h,00h ; jmp 0x4d5591
loc_4d5172:
push 4
lea eax, [esp + 05Ch]
push offset aAnp3
push eax
mov byte ptr [esp + 01Bh], 0
call near ptr strncmp
add esp, 0Ch
test eax, eax
jne short loc_4d5194
mov byte ptr [esp + 0Fh], 1
loc_4d5194:
push 018h
lea ecx, [esp + 0BCh]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea edx, [esp + 040h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
lea eax, [esp + 0D0h]
push eax
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov esi, eax
add esp, 01Ch
test esi, esi
jne short loc_4d520a
mov eax, dword ptr ds:[_ifpFilesAllocated]
mov esi, eax
shl esi, 5
push 010h
lea ecx, [esp + 0BCh]
add esi, offset _ZN12CAnimManager14ms_aAnimBlocksE
push ecx
inc eax
push esi
mov dword ptr ds:[_ifpFilesAllocated], eax
call near ptr strncpy
mov edx, dword ptr [esp + 03Ch]
mov eax, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
push esi
mov dword ptr [esi + 018h], edx
mov dword ptr [esi + 014h], eax
call near ptr _ZN12CAnimManager18GetFirstAssocGroupEPKc
add esp, 010h
mov dword ptr [esi + 01Ch], eax
jmp short loc_4d5221
loc_4d520a:
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_4d5221
mov ecx, dword ptr [esp + 030h]
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
mov dword ptr [esi + 014h], edx
loc_4d5221:
mov eax, dword ptr [esi + 014h]
mov byte ptr [esi + 010h], 1
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esp + 030h]
test eax, eax
mov dword ptr [esp + 044h], 0
db 0Fh,08Eh,051h,03h,00h,00h ; jle 0x4d5591
mov eax, dword ptr [esp + 02Ch]
sub esi, offset _ZN12CAnimManager14ms_aAnimBlocksE
lea ecx, [eax + eax*2]
sar esi, 5
lea edx, [ecx*8 + _ZN12CAnimManager14ms_aAnimationsE]
mov dword ptr [esp + 04Ch], esi
mov dword ptr [esp + 048h], edx
nop
loc_4d5260:
mov eax, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 02Ch]
mov esi, eax
add eax, 018h
mov dword ptr [esp + 048h], eax
push 018h
lea eax, [esp + 0BCh]
push eax
inc edx
push ebx
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 024h], esi
mov dword ptr [esp + 038h], edx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea ecx, [esp + 050h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [esp + 027h]
add esp, 018h
test al, al
je short loc_4d52e1
push 4
lea edx, [esp + 054h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea eax, [esp + 064h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov cl, byte ptr [esp + 06Ch]
mov edx, dword ptr [esp + 068h]
and cl, 1
push 0
push edx
mov byte ptr [esi + 0Ah], cl
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 020h
mov dword ptr [esp + 028h], eax
loc_4d52e1:
mov esi, dword ptr [esp + 018h]
lea eax, [esp + 0B8h]
push eax
mov ecx, esi
call near ptr CIfpAnimations__setName
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 04Ch]
lea edx, [eax + eax*2]
mov word ptr [esi + 8], ax
mov edi, eax
lea eax, [edx*4 + 4]
push eax
mov dword ptr [esi + 0Ch], ecx
mov byte ptr [esi + 0Bh], 0
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 023Ch], 0
je short loc_4d5349
push offset _ZN18CAnimBlendSequenceD2Ev
push offset ??0CAnimBlendSequence@@QAE@XZ
push edi
lea esi, [eax + 4]
push 0Ch
push esi
mov dword ptr [eax], edi
call near ptr __vector_constructor
jmp short loc_4d534b
loc_4d5349:
xor esi, esi
loc_4d534b:
mov eax, dword ptr [esp + 040h]
test eax, eax
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + 023Ch], 0FFFFFFFFh
mov dword ptr [ecx + 4], esi
mov byte ptr [esp + 017h], 1
mov dword ptr [esp + 01Ch], 0
db 0Fh,08Eh,0EBh,01h,00h,00h ; jle 0x4d5561
mov edi, dword ptr [esp + 028h]
mov dword ptr [esp + 038h], 0
loc_4d5382:
push 018h
lea edx, [esp + 0BCh]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea eax, [esp + 044h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea ecx, [esp + 02Ch]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea edx, [esp + 064h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 048h]
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [esp + 068h]
add esp, 030h
lea ecx, [esp + 0B8h]
add esi, eax
push ecx
mov ecx, esi
call near ptr CAnimBlendSequence__setName
mov edx, dword ptr [esp + 03Ch]
push edx
mov ecx, esi
call near ptr dummy_4D0C70
mov al, byte ptr [esp + 017h]
test al, al
mov eax, dword ptr [esp + 034h]
je short loc_4d5411
cmp eax, 1
mov byte ptr [esp + 017h], 0
je short loc_4d5409
cmp eax, 2
je short loc_4d5409
mov ecx, dword ptr [esp + 018h]
mov byte ptr [ecx + 0Ah], 1
jmp short loc_4d5411
loc_4d5409:
mov edx, dword ptr [esp + 018h]
mov byte ptr [edx + 0Ah], 0
loc_4d5411:
dec eax
cmp eax, 3
db 0Fh,087h,016h,01h,00h,00h ; ja 0x4d5531
db 0FFh,024h,085h,0B8h,055h,04Dh,00h ; jmp dword ptr [eax*4 + 0x4d55b8]
loc_4d5422:
mov eax, dword ptr [esp + 010h]
push edi
push 0
push 0
push eax
mov ecx, esi
call near ptr CAnimBlendSequence__setNumFrames
mov cl, byte ptr [esi + 4]
mov eax, dword ptr [esp + 010h]
shr cl, 1
lea edx, [eax + eax*4]
shl edx, 2
test cl, 1
mov ecx, dword ptr [esi + 8]
push edx
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [esp + 01Bh]
add esp, 0Ch
test al, al
je near ptr loc_4d553d
mov eax, dword ptr [esp + 010h]
lea eax, [eax + eax*4]
lea edi, [edi + eax*4]
jmp near ptr def_4D541B
loc_4d546e:
mov ecx, dword ptr [esp + 010h]
push edi
push 0
push 1
push ecx
mov ecx, esi
call near ptr CAnimBlendSequence__setNumFrames
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 8]
mov dl, byte ptr [esi + 4]
shl ecx, 5
push ecx
push eax
push ebx
shr dl, 1
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [esp + 01Bh]
add esp, 0Ch
test al, al
je near ptr loc_4d553d
mov edx, dword ptr [esp + 010h]
shl edx, 5
jmp near ptr loc_4d552f
loc_4d54b1:
mov eax, dword ptr [esp + 010h]
push edi
push 1
push 0
push eax
mov ecx, esi
call near ptr CAnimBlendSequence__setNumFrames
mov cl, byte ptr [esi + 4]
mov eax, dword ptr [esp + 010h]
shr cl, 1
lea edx, [eax + eax*4]
shl edx, 1
test cl, 1
mov ecx, dword ptr [esi + 8]
push edx
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [esp + 01Bh]
add esp, 0Ch
test al, al
je short loc_4d553d
mov eax, dword ptr [esp + 010h]
lea eax, [eax + eax*4]
lea edi, [edi + eax*2]
jmp short def_4D541B
loc_4d54f5:
mov ecx, dword ptr [esp + 010h]
push edi
push 1
push 1
push ecx
mov ecx, esi
call near ptr CAnimBlendSequence__setNumFrames
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 8]
mov dl, byte ptr [esi + 4]
shl ecx, 4
push ecx
push eax
push ebx
shr dl, 1
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [esp + 01Bh]
add esp, 0Ch
test al, al
je short loc_4d553d
mov edx, dword ptr [esp + 010h]
shl edx, 4
loc_4d552f:
add edi, edx
def_4D541B:
mov al, byte ptr [esp + 0Fh]
test al, al
je short loc_4d553d
or byte ptr [esi + 4], 8
loc_4d553d:
mov eax, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 040h]
inc eax
add edx, 0Ch
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 038h], edx
db 0Fh,08Ch,025h,0FEh,0FFh,0FFh ; jl 0x4d5382
mov dword ptr [esp + 028h], edi
loc_4d5561:
mov eax, dword ptr [esp + 018h]
mov cl, byte ptr [eax + 0Ah]
test cl, cl
jne short loc_4d557c
mov esi, eax
mov ecx, esi
call near ptr sub_4cf4e0
mov ecx, esi
call near ptr sub_4cf2f0
loc_4d557c:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 030h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 044h], eax
db 0Fh,08Ch,0CFh,0FCh,0FFh,0FFh ; jl 0x4d5260
loc_4d5591:
mov eax, dword ptr [esp + 02Ch]
cmp eax, dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE]
jle short loc_4d55a2
mov dword ptr ds:[_ZN12CAnimManager16ms_numAnimationsE], eax
loc_4d55a2:
mov ecx, dword ptr [esp + 0234h]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h
jpt_4D541B:
dd offset loc_4d5422
db 06Eh,054h,04Dh,00h,0B1h,054h,04Dh,00h,0F5h,054h,04Dh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
