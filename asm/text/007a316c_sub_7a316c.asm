.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern aCannotBindSa_1:byte
extern aCannotBindSa_2:byte
extern aCannotMatchT_1:byte
extern aCannotMatchT_2:byte
extern aInternalErr_15:byte
extern aUnableToMatc_0:byte
extern aUnableToMatchT:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_78572c:near
extern sub_7899a1:near
extern sub_7a2a55:near
extern sub_7a2b4b:near
public sub_7a316c
public loc_7a3198
public loc_7a31c1
public loc_7a31f0
public loc_7a3287
public loc_7a3290
public loc_7a3293
public loc_7a32b0
public loc_7a32be
public loc_7a32df
public loc_7a331b
public loc_7a3326
public loc_7a333a
public loc_7a3364
public loc_7a336f
public loc_7a3372
public loc_7a3388
public loc_7a33a8
public loc_7a33e6
public loc_7a33fd
public loc_7a33ff
public loc_7a3439
public loc_7a3455
public loc_7a3466
public loc_7a347c
public loc_7a3494
public loc_7a3495
public loc_7a34b5
public loc_7a34c1
public loc_7a34f4
public loc_7a35c9
public loc_7a35ef
public loc_7a35fb
public loc_7a361a
public loc_7a3630
public loc_7a3683
public loc_7a3686
public loc_7a368e
public loc_7a36b7
public loc_7a36c5
public loc_7a36d8
public loc_7a36da
public loc_7a36dc
public loc_7a36eb
public loc_7a36fd
public loc_7a370a
public loc_7a3713
public loc_7a371a
public loc_7a3730
public loc_7a373c
public loc_7a3746
public loc_7a3749
public loc_7a3750
public loc_7a3755
public loc_7a3763
public loc_7a3768
public loc_7a3770
.text segment byte public use32 'CODE'
sub_7a316c:
push ebp
lea ebp, [esp - 068h]
sub esp, 084h
and dword ptr [ebp + 044h], 0
push ebx
push esi
push edi
xor eax, eax
cmp dword ptr [ebp + 074h], 0
lea edi, [ebp + 020h]
stosd
stosd
mov ebx, ecx
stosd
jbe near ptr loc_7a36d8
mov eax, dword ptr [ebp + 070h]
mov dword ptr [ebp + 050h], eax
loc_7a3198:
mov eax, dword ptr [ebp + 050h]
mov ecx, dword ptr [eax]
test ecx, ecx
je near ptr loc_7a36c5
mov edx, dword ptr [ecx]
mov eax, edx
and eax, 0FFFFFFh
and edx, 0FF000000h
cmp edx, 040000000h
mov esi, eax
jne short loc_7a31c1
xor eax, eax
inc eax
loc_7a31c1:
cmp eax, dword ptr [ebp + 07Ch]
jne near ptr loc_7a36c5
cmp edx, 034000000h
je near ptr loc_7a36c5
xor eax, eax
cmp dword ptr [ebp + 07Ch], eax
mov dword ptr [ebp + 05Ch], eax
mov dword ptr [ebp + 064h], eax
jbe near ptr loc_7a32b0
mov eax, dword ptr [ecx + 8]
lea eax, [eax + esi*4]
mov dword ptr [ebp + 060h], eax
loc_7a31f0:
push 0
xor edi, edi
inc edi
push edi
push dword ptr [ebp + 060h]
mov ecx, ebx
push dword ptr [ebx + 0134h]
push dword ptr [ebx + 0140h]
call near ptr sub_7a2a55
mov esi, dword ptr [ebp + 064h]
shl esi, 2
test eax, eax
mov dword ptr [ebp + 058h], eax
mov dword ptr [ebp + esi*1 - 010h], eax
je short loc_7a3290
cmp dword ptr [eax], 030000003h
jne short loc_7a3290
push 0
push 0
lea edi, [ebp + esi*1 - 01Ch]
push edi
lea eax, [ebp + esi*1 - 4]
push eax
lea eax, [ebp + esi*1 + 030h]
push eax
push dword ptr [ebp + 058h]
mov ecx, ebx
push dword ptr [ebx + 0134h]
push dword ptr [ebx + 0140h]
call near ptr sub_7a2b4b
push 0
push 1
lea ecx, [ebp + 03Ch]
push ecx
lea ecx, [ebp + esi*1 + 8]
push ecx
lea eax, [ebp + esi*1 + 014h]
push eax
push dword ptr [ebp + 058h]
mov ecx, ebx
push 4
push dword ptr [ebp + 078h]
mov dword ptr [ebp + 054h], eax
call near ptr sub_7a2b4b
cmp dword ptr [edi], 0
je short loc_7a3287
mov eax, dword ptr [ebp + 054h]
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebp + 014h]
jne short loc_7a3287
cmp dword ptr [ebp + 03Ch], 0
jne short loc_7a3293
loc_7a3287:
mov dword ptr [ebp + 05Ch], 1
jmp short loc_7a3293
loc_7a3290:
mov dword ptr [ebp + 05Ch], edi
loc_7a3293:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
add dword ptr [ebp + 060h], 4
cmp eax, dword ptr [ebp + 07Ch]
jb near ptr loc_7a31f0
cmp dword ptr [ebp + 05Ch], 0
jne near ptr loc_7a36c5
loc_7a32b0:
xor edi, edi
cmp dword ptr [ebp + 07Ch], edi
mov dword ptr [ebp + 064h], edi
jbe near ptr loc_7a34b5
loc_7a32be:
mov eax, dword ptr [ebx + 088h]
cmp eax, dword ptr [ebx + 0138h]
mov dword ptr [ebp + 054h], eax
jae near ptr loc_7a3388
mov ecx, dword ptr [ebx + 0144h]
lea ecx, [ecx + eax*4]
mov dword ptr [ebp + 058h], ecx
loc_7a32df:
mov ecx, dword ptr [ebp + 058h]
mov esi, dword ptr [ecx]
cmp esi, edi
mov dword ptr [ebp + 060h], esi
je near ptr loc_7a3372
mov ecx, dword ptr [ebp + 050h]
mov ecx, dword ptr [ecx]
test ecx, ecx
je short loc_7a3372
cmp dword ptr [esi], 0
je short loc_7a3372
mov edx, dword ptr [ecx]
mov edi, dword ptr [ecx + 4]
mov eax, edx
and eax, 0FFFFFFh
cmp edx, 0EF000003h
mov dword ptr [ebp + 04Ch], edi
jne short loc_7a331b
mov dword ptr [ebp + 04Ch], 6
loc_7a331b:
cmp eax, dword ptr [ebp + 04Ch]
mov dword ptr [ebp + 05Ch], eax
jae short loc_7a336f
mov edi, dword ptr [esi + 4]
loc_7a3326:
and dword ptr [ebp + 048h], 0
test edi, edi
jbe short loc_7a3364
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 05Ch]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [esi + 8]
loc_7a333a:
mov edi, dword ptr [eax]
cmp edi, edx
je near ptr loc_7a36fd
mov esi, dword ptr [ebx + 014h]
mov esi, dword ptr [esi + edi*4]
cmp dword ptr [esi + 024h], edx
mov esi, dword ptr [ebp + 060h]
je near ptr loc_7a36fd
inc dword ptr [ebp + 048h]
mov edi, dword ptr [esi + 4]
add eax, 4
cmp dword ptr [ebp + 048h], edi
jb short loc_7a333a
loc_7a3364:
inc dword ptr [ebp + 05Ch]
mov eax, dword ptr [ebp + 05Ch]
cmp eax, dword ptr [ebp + 04Ch]
jb short loc_7a3326
loc_7a336f:
mov eax, dword ptr [ebp + 054h]
loc_7a3372:
add dword ptr [ebp + 058h], 4
inc eax
xor edi, edi
cmp eax, dword ptr [ebx + 0138h]
mov dword ptr [ebp + 054h], eax
jb near ptr loc_7a32df
loc_7a3388:
mov ecx, dword ptr [ebp + 064h]
cmp ecx, 1
jb short loc_7a33a8
mov eax, dword ptr [ebp + ecx*4 + 02Ch]
cmp eax, dword ptr [ebp + 014h]
jbe near ptr loc_7a371a
inc eax
cmp dword ptr [ebp + ecx*4 + 030h], eax
jne near ptr loc_7a371a
loc_7a33a8:
mov esi, ecx
mov ecx, dword ptr [ebx + 014h]
shl esi, 2
mov eax, dword ptr [ebp + esi*1 - 010h]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ebp + esi*1 - 4]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [ecx + edx*4]
cmp dword ptr [edx + 020h], edi
jne near ptr loc_7a3730
mov edx, dword ptr [ebp + esi*1 + 8]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 020h]
cmp eax, edi
je short loc_7a33e6
cmp eax, 060000h
jne near ptr loc_7a373c
loc_7a33e6:
push 038h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_7a33fd
mov ecx, eax
call near ptr sub_7851ab
mov ecx, eax
jmp short loc_7a33ff
loc_7a33fd:
xor ecx, ecx
loc_7a33ff:
cmp ecx, edi
mov dword ptr [ebp + esi*1 + 020h], ecx
je near ptr loc_7a3749
mov edx, dword ptr [ebp + 07Ch]
lea eax, [edx - 1]
cmp dword ptr [ebp + 064h], eax
jne short loc_7a347c
mov eax, dword ptr [ebp + 050h]
mov eax, dword ptr [eax]
mov eax, dword ptr [eax]
cmp eax, 0EF000003h
jne short loc_7a3439
cmp edx, 3
jne near ptr loc_7a3750
push edi
push 4
push 9
push 0EA000003h
jmp short loc_7a3495
loc_7a3439:
cmp eax, 0EE000003h
jne short loc_7a3455
cmp edx, 3
jne near ptr loc_7a3750
push edi
push 4
push 6
push 0E9000003h
jmp short loc_7a3495
loc_7a3455:
cmp edx, 1
push edi
push 4
push 6
jne short loc_7a3466
push 0EB000003h
jmp short loc_7a3495
loc_7a3466:
xor eax, eax
cmp dword ptr [ebp + 07Ch], 3
setne al
dec eax
and eax, 02000000h
add eax, 0E3000003h
jmp short loc_7a3494
loc_7a347c:
xor eax, eax
cmp dword ptr [ebp + 07Ch], 3
push edi
setne al
push edi
push 6
dec eax
and eax, 02000000h
add eax, 0E2000003h
loc_7a3494:
push eax
loc_7a3495:
call near ptr sub_785202
mov esi, eax
cmp esi, edi
jl near ptr loc_7a36da
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
xor edi, edi
cmp eax, dword ptr [ebp + 07Ch]
jb near ptr loc_7a32be
loc_7a34b5:
cmp dword ptr [ebp + 07Ch], edi
mov dword ptr [ebp + 064h], edi
jbe near ptr loc_7a35ef
loc_7a34c1:
mov eax, dword ptr [ebp + 064h]
and dword ptr [ebp + 058h], 0
shl eax, 2
mov ecx, dword ptr [ebp + eax*1 - 010h]
mov edi, dword ptr [ebp + eax*1 + 020h]
mov dword ptr [ebp + 048h], ecx
mov ecx, dword ptr [ebp + eax*1 - 01Ch]
mov dword ptr [ebp + 05Ch], ecx
mov ecx, dword ptr [ebp + eax*1 + 8]
mov eax, dword ptr [ebp + eax*1 - 4]
shl ecx, 2
push 0Ch
shl eax, 2
pop esi
mov dword ptr [ebp + 04Ch], ecx
mov dword ptr [ebp + 054h], eax
loc_7a34f4:
mov eax, dword ptr [ebp + 048h]
fldz
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ebp + 054h]
mov eax, dword ptr [edx + eax*1]
mov edx, dword ptr [ebp + 04Ch]
mov dword ptr [esi + ecx*1 - 0Ch], eax
mov eax, dword ptr [ebp + 048h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [edx + eax*1]
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + ecx*1], eax
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [esi + eax*1 - 0Ch]
mov eax, dword ptr [esi + eax*1]
mov edx, dword ptr [ecx + edx*4]
mov eax, dword ptr [ecx + eax*4]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [ebx + 058h]
mov ecx, ebx
mov dword ptr [ebp + 02Ch], edx
mov dword ptr [ebp + 040h], eax
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp + 060h], ecx
mov ecx, dword ptr [edi + 8]
mov dword ptr [esi + ecx*1], eax
mov eax, dword ptr [ebp + 05Ch]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [esi + eax*1 - 0Ch]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp + 02Ch]
call near ptr sub_78572c
mov eax, dword ptr [ebp + 040h]
mov eax, dword ptr [eax + 020h]
mov dword ptr [ebp + 040h], eax
mov eax, dword ptr [ebp + 03Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
and ecx, 0FFFFFFh
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
push dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp + 060h]
call near ptr sub_78572c
mov eax, dword ptr [ebp + 060h]
mov ecx, dword ptr [ebp + 058h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [ebp + 040h]
mov dword ptr [eax + 020h], ecx
mov eax, dword ptr [ebp + 050h]
mov eax, dword ptr [eax]
cmp dword ptr [eax], 0EF000003h
jne short loc_7a35c9
mov ecx, dword ptr [ebp + 07Ch]
dec ecx
cmp dword ptr [ebp + 064h], ecx
jne short loc_7a35c9
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [esi + eax*1 + 0Ch]
mov dword ptr [esi + ecx*1 + 0Ch], eax
loc_7a35c9:
inc dword ptr [ebp + 058h]
add dword ptr [ebp + 054h], 4
add dword ptr [ebp + 04Ch], 4
add esi, 4
cmp esi, 018h
jb near ptr loc_7a34f4
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
cmp eax, dword ptr [ebp + 07Ch]
jb near ptr loc_7a34c1
loc_7a35ef:
mov eax, dword ptr [ebp + 07Ch]
mov esi, dword ptr [ebp + eax*4 + 01Ch]
mov edx, dword ptr [ebp + 050h]
xor eax, eax
loc_7a35fb:
mov ecx, dword ptr [edx]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [eax + ecx*1]
mov edi, dword ptr [esi + 010h]
mov dword ptr [eax + edi*1], ecx
add eax, 4
cmp eax, 010h
jb short loc_7a35fb
mov ecx, dword ptr [ebp + 07Ch]
xor eax, eax
test ecx, ecx
jbe short loc_7a3630
loc_7a361a:
mov esi, dword ptr [ebp + eax*4 + 030h]
mov edi, dword ptr [ebp + 078h]
cmp dword ptr [edi + esi*4], 0
jne near ptr loc_7a3713
inc eax
cmp eax, ecx
jb short loc_7a361a
loc_7a3630:
mov eax, dword ptr [edx]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax]
mov esi, dword ptr [ebx + 014h]
mov esi, dword ptr [esi + eax*4]
mov eax, dword ptr [esi]
mov edi, dword ptr [ebx + 010h]
mov edi, dword ptr [edi + eax*4]
mov eax, dword ptr [edi + 4]
test al, 040h
je near ptr loc_7a3755
test ax, 0420h
mov eax, dword ptr [ebp + ecx*4 + 02Ch]
je short loc_7a3683
cmp eax, dword ptr [esi + 8]
je short loc_7a3686
test byte ptr [edi + 5], 4
mov eax, dword ptr [ebp + 07Ch]
push dword ptr [ebp + eax*4 + 02Ch]
mov ecx, dword ptr [ebp + 044h]
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [eax + ecx*4]
je near ptr loc_7a3763
push offset aCannotBindSa_1
jmp near ptr loc_7a3768
loc_7a3683:
mov dword ptr [esi + 8], eax
loc_7a3686:
and dword ptr [ebp + 064h], 0
test ecx, ecx
jbe short loc_7a36c5
loc_7a368e:
mov ecx, dword ptr [ebp + 064h]
mov edi, dword ptr [ebp + 078h]
shl ecx, 2
lea eax, [ebp + ecx*1 + 020h]
mov ecx, dword ptr [ebp + ecx*1 + 030h]
mov esi, dword ptr [eax]
and dword ptr [eax], 0
mov dword ptr [edi + ecx*4], esi
mov ecx, dword ptr [edx]
test ecx, ecx
je short loc_7a36b7
push 1
call near ptr sub_784bd1
mov edx, dword ptr [ebp + 050h]
loc_7a36b7:
and dword ptr [edx], 0
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
cmp eax, dword ptr [ebp + 07Ch]
jb short loc_7a368e
loc_7a36c5:
inc dword ptr [ebp + 044h]
mov eax, dword ptr [ebp + 044h]
add dword ptr [ebp + 050h], 4
cmp eax, dword ptr [ebp + 074h]
jb near ptr loc_7a3198
loc_7a36d8:
xor esi, esi
loc_7a36da:
xor edi, edi
loc_7a36dc:
mov ecx, dword ptr [ebp + edi*4 + 020h]
test ecx, ecx
je short loc_7a36eb
push 1
call near ptr sub_784bd1
loc_7a36eb:
inc edi
cmp edi, 3
jb short loc_7a36dc
pop edi
mov eax, esi
pop esi
pop ebx
add ebp, 068h
leave
ret 010h
loc_7a36fd:
push offset aUnableToMatchT
push 011ACh
push dword ptr [esi + 034h]
loc_7a370a:
push ebx
call near ptr sub_7899a1
add esp, 010h
loc_7a3713:
mov esi, 080004005h
jmp short loc_7a36da
loc_7a371a:
mov eax, dword ptr [ebx + 030h]
and eax, 0FFh
push eax
push offset aUnableToMatc_0
push 011ADh
push edi
jmp short loc_7a3770
loc_7a3730:
push offset aCannotMatchT_1
push 011AEh
jmp short loc_7a3746
loc_7a373c:
push offset aCannotMatchT_2
push 011AFh
loc_7a3746:
push edi
jmp short loc_7a370a
loc_7a3749:
mov esi, 08007000Eh
jmp short loc_7a36da
loc_7a3750:
xor esi, esi
inc esi
jmp short loc_7a36da
loc_7a3755:
push offset aInternalErr_15
push 012CCh
push 0
jmp short loc_7a370a
loc_7a3763:
push offset aCannotBindSa_2
loc_7a3768:
push 011A3h
push dword ptr [eax + 034h]
loc_7a3770:
push ebx
call near ptr sub_7899a1
add esp, 014h
jmp short loc_7a3713
.text ends
end
