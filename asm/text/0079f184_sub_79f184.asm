.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern fMinusOne:byte
extern fZero:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern unk_859060:byte
extern unk_862e38:byte
extern unk_86b300:byte
extern unk_86f990:byte
extern unk_880940:byte
extern unk_880948:byte
public sub_79f184
public loc_79f1fd
public loc_79f208
public loc_79f220
public loc_79f23c
public loc_79f26a
public loc_79f26d
public loc_79f299
public loc_79f2a4
public loc_79f2aa
public loc_79f2c9
public loc_79f2cf
public loc_79f2da
public loc_79f2dd
public loc_79f2e5
public loc_79f2ef
public loc_79f2f7
public loc_79f31a
public loc_79f326
public loc_79f338
public loc_79f354
public loc_79f366
public loc_79f393
public loc_79f3b7
public loc_79f3d8
public loc_79f3f9
public loc_79f41a
public loc_79f43f
public loc_79f453
public loc_79f473
public loc_79f4ca
public loc_79f4df
public loc_79f523
public loc_79f526
public loc_79f538
public loc_79f53e
public loc_79f560
public loc_79f572
public loc_79f5b2
public loc_79f5b4
public loc_79f629
public loc_79f63b
public loc_79f648
public loc_79f656
public loc_79f68f
public loc_79f6d8
public loc_79f6da
public loc_79f6dd
public loc_79f6e8
public loc_79f6fb
public loc_79f70e
public loc_79f71e
public loc_79f728
public loc_79f737
.text segment byte public use32 'CODE'
sub_79f184:
push ebp
lea ebp, [esp - 078h]
sub esp, 08Ch
and dword ptr [ebp + 060h], 0
and dword ptr [ebp + 070h], 0
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov dword ptr [ebp + 06Ch], ecx
and ecx, 0FFFFFFh
push esi
mov dword ptr [ebp + 064h], ecx
push edi
lea edi, [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov esi, dword ptr [edi]
mov ecx, dword ptr [ecx + esi*4]
mov dword ptr [ebp + 05Ch], ecx
mov ecx, dword ptr [edx]
cmp ecx, dword ptr [ebx + 060h]
mov dword ptr [ebp + 054h], edx
mov edx, dword ptr [ebx + 010h]
mov esi, dword ptr [edx + ecx*4]
mov dword ptr [ebp + 074h], esi
jne short loc_79f23c
mov esi, dword ptr [ebp + 05Ch]
mov esi, dword ptr [esi]
mov edx, dword ptr [edx + esi*4]
test byte ptr [edx + 4], 080h
je short loc_79f23c
mov edx, dword ptr [ebp + 06Ch]
and edx, 0FF000000h
cmp edx, 025000000h
jne short loc_79f23c
mov dword ptr [ebp + 06Ch], eax
mov eax, edi
loc_79f1fd:
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ecx + edx*4]
fld qword ptr [ecx + 010h]
loc_79f208:
and dword ptr [ebp + 068h], 0
fstp dword ptr [ebp + 05Ch]
cmp dword ptr [ebp + 064h], 0
jbe near ptr loc_79f366
mov edx, dword ptr [ebp + 06Ch]
mov esi, eax
sub edx, eax
loc_79f220:
cmp dword ptr [ebp + 070h], 0
mov ecx, dword ptr [edx + esi*1]
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax + ecx*4]
je near ptr loc_79f2ef
and dword ptr [ebp + 074h], 0
jmp near ptr loc_79f2f7
loc_79f23c:
mov edx, dword ptr [ebp + 05Ch]
mov edx, dword ptr [edx]
cmp edx, dword ptr [ebx + 060h]
mov dword ptr [ebp + 058h], edx
jne short loc_79f26a
mov edx, dword ptr [ebp + 074h]
test byte ptr [edx + 4], 080h
je short loc_79f26a
mov edx, dword ptr [ebp + 06Ch]
mov esi, edx
and esi, 0FF000000h
cmp esi, 025000000h
jne short loc_79f26d
mov dword ptr [ebp + 06Ch], edi
jmp short loc_79f1fd
loc_79f26a:
mov edx, dword ptr [ebp + 06Ch]
loc_79f26d:
mov esi, dword ptr [ebx + 060h]
cmp ecx, esi
jne short loc_79f2da
cmp dword ptr [ebp + 058h], esi
jne short loc_79f2da
and edx, 0FF000000h
cmp edx, 024000000h
jne short loc_79f2da
mov esi, dword ptr [ebp + 064h]
test esi, esi
mov dword ptr [ebp + 070h], 1
jbe short loc_79f2aa
mov ecx, eax
sub edi, eax
loc_79f299:
mov edx, dword ptr [ecx]
cmp edx, dword ptr [edi + ecx*1]
je short loc_79f2a4
and dword ptr [ebp + 070h], 0
loc_79f2a4:
add ecx, 4
dec esi
jne short loc_79f299
loc_79f2aa:
mov ecx, dword ptr [ebp + 054h]
mov ecx, dword ptr [ecx + 020h]
mov edx, dword ptr [ebp + 05Ch]
cmp ecx, dword ptr [edx + 020h]
jne short loc_79f2da
mov edx, 080000h
cmp ecx, edx
jne short loc_79f2c9
fld dword ptr ds:[fMinusOne]
jmp short loc_79f2cf
loc_79f2c9:
db 085h,0CAh ; test edx, ecx
jne short loc_79f2da
fld1
loc_79f2cf:
cmp dword ptr [ebp + 070h], 0
mov dword ptr [ebp + 06Ch], eax
jne short loc_79f2e5
fstp st(0)
loc_79f2da:
xor eax, eax
inc eax
loc_79f2dd:
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
loc_79f2e5:
mov eax, dword ptr [ebp + 074h]
db 0DCh,0C0h ; fadd st(0), st(0)
jmp near ptr loc_79f208
loc_79f2ef:
mov edi, dword ptr [esi]
mov eax, dword ptr [eax + edi*4]
mov dword ptr [ebp + 074h], eax
loc_79f2f7:
mov eax, dword ptr [ebx + 094h]
cmp dword ptr [ecx + 03Ch], eax
jne short loc_79f2da
cmp dword ptr [ecx + 038h], eax
jne short loc_79f2da
test dword ptr [ecx + 020h], 0FFE00h
jne short loc_79f2da
xor edi, edi
cmp dword ptr [ebp + 060h], edi
jbe short loc_79f326
mov eax, dword ptr [ecx + 02Ch]
loc_79f31a:
cmp eax, dword ptr [ebp + edi*4 + 03Ch]
je short loc_79f326
inc edi
cmp edi, dword ptr [ebp + 060h]
jb short loc_79f31a
loc_79f326:
cmp edi, dword ptr [ebp + 060h]
jne short loc_79f338
mov eax, dword ptr [ecx + 02Ch]
mov ecx, dword ptr [ebp + 060h]
inc dword ptr [ebp + 060h]
mov dword ptr [ebp + ecx*4 + 03Ch], eax
loc_79f338:
cmp dword ptr [ebp + 070h], 0
jne short loc_79f354
mov eax, dword ptr [ebp + 074h]
fld qword ptr [eax + 010h]
fld st(0)
fld dword ptr [ebp + 05Ch]
fcompp
fnstsw ax
fstp st(0)
test ah, 044h
jp short loc_79f2da
loc_79f354:
inc dword ptr [ebp + 068h]
mov eax, dword ptr [ebp + 068h]
add esi, 4
cmp eax, dword ptr [ebp + 064h]
jb near ptr loc_79f220
loc_79f366:
fld dword ptr [ebp + 05Ch]
fabs
fld st(0)
fabs
fcomp qword ptr ds:[unk_86f990]
fnstsw ax
test ah, 044h
jp short loc_79f393
test byte ptr [ebx + 091h], 2
je short loc_79f393
fstp st(0)
mov dword ptr [ebp + 070h], 0400h
jmp near ptr loc_79f43f
loc_79f393:
fcom qword ptr ds:[unk_880948]
fnstsw ax
test ah, 044h
jp short loc_79f3b7
test byte ptr [ebx + 091h], 4
je short loc_79f3b7
fstp st(0)
mov dword ptr [ebp + 070h], 0800h
jmp near ptr loc_79f43f
loc_79f3b7:
fcom qword ptr ds:[unk_86b300]
fnstsw ax
test ah, 044h
jp short loc_79f3d8
test byte ptr [ebx + 091h], 8
je short loc_79f3d8
fstp st(0)
mov dword ptr [ebp + 070h], 01000h
jmp short loc_79f43f
loc_79f3d8:
fcom qword ptr ds:[unk_859060]
fnstsw ax
test ah, 044h
jp short loc_79f3f9
test byte ptr [ebx + 091h], 010h
je short loc_79f3f9
fstp st(0)
mov dword ptr [ebp + 070h], 02000h
jmp short loc_79f43f
loc_79f3f9:
fcom qword ptr ds:[unk_862e38]
fnstsw ax
test ah, 044h
jp short loc_79f41a
test byte ptr [ebx + 091h], 020h
je short loc_79f41a
fstp st(0)
mov dword ptr [ebp + 070h], 04000h
jmp short loc_79f43f
loc_79f41a:
fcomp qword ptr ds:[unk_880940]
fnstsw ax
test ah, 044h
jp near ptr loc_79f2da
test byte ptr [ebx + 091h], 040h
je near ptr loc_79f2da
mov dword ptr [ebp + 070h], 08000h
loc_79f43f:
fld dword ptr [ebp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_79f453
or byte ptr [ebp + 072h], 8
loc_79f453:
xor eax, eax
lea edi, [ebp + 02Ch]
stosd
stosd
stosd
xor edx, edx
cmp dword ptr [ebp + 060h], edx
stosd
mov dword ptr [ebp + 068h], edx
jbe near ptr loc_79f560
lea eax, [ebp - 014h]
mov dword ptr [ebp + 058h], eax
mov dword ptr [ebp + 074h], edx
loc_79f473:
mov eax, dword ptr [ebp + 068h]
mov ecx, dword ptr [ebp + eax*4 + 03Ch]
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ecx]
and eax, 0FF000000h
cmp eax, 040000000h
je near ptr loc_79f2da
cmp eax, 048000000h
je near ptr loc_79f2da
cmp eax, 044000000h
je near ptr loc_79f2da
cmp eax, 04C000000h
je near ptr loc_79f2da
mov edi, dword ptr [ebp + 058h]
mov esi, dword ptr [ecx + 0Ch]
or eax, 0FFFFFFFFh
stosd
stosd
stosd
stosd
xor edi, edi
cmp dword ptr [ebp + 064h], edx
mov dword ptr [ebp + 054h], edx
jbe short loc_79f53e
loc_79f4ca:
and dword ptr [ebp + 050h], 0
test esi, esi
jbe short loc_79f538
mov eax, dword ptr [ecx + 010h]
mov edx, dword ptr [ebp + 074h]
mov dword ptr [ebp + 04Ch], eax
lea edx, [ebp + edx*1 - 014h]
loc_79f4df:
mov eax, dword ptr [ebp + 06Ch]
mov eax, dword ptr [eax + edi*4]
mov esi, dword ptr [ebp + 04Ch]
cmp dword ptr [esi], eax
jne short loc_79f526
mov eax, dword ptr [ebp + 068h]
lea eax, [ebp + eax*4 + 02Ch]
inc dword ptr [eax]
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov esi, dword ptr [eax + edi*4]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 021h], 2
mov dword ptr [edx], edi
je short loc_79f523
fld dword ptr [ebp + 05Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp near ptr loc_79f2da
loc_79f523:
inc dword ptr [ebp + 054h]
loc_79f526:
inc dword ptr [ebp + 050h]
mov esi, dword ptr [ecx + 0Ch]
add dword ptr [ebp + 04Ch], 4
add edx, 4
cmp dword ptr [ebp + 050h], esi
jb short loc_79f4df
loc_79f538:
inc edi
cmp edi, dword ptr [ebp + 064h]
jb short loc_79f4ca
loc_79f53e:
cmp dword ptr [ebp + 054h], esi
jne near ptr loc_79f2da
inc dword ptr [ebp + 068h]
mov eax, dword ptr [ebp + 068h]
add dword ptr [ebp + 058h], 010h
add dword ptr [ebp + 074h], 010h
xor edx, edx
cmp eax, dword ptr [ebp + 060h]
jb near ptr loc_79f473
loc_79f560:
cmp dword ptr [ebp + 060h], edx
mov dword ptr [ebp + 064h], edx
jbe near ptr loc_79f70e
lea eax, [ebp - 014h]
mov dword ptr [ebp + 050h], eax
loc_79f572:
mov ecx, dword ptr [ebp + 064h]
mov edx, dword ptr [ebx + 018h]
shl ecx, 2
mov eax, dword ptr [ebp + ecx*1 + 03Ch]
shl eax, 2
mov esi, dword ptr [eax + edx*1]
mov dword ptr [ebp + 04Ch], eax
mov eax, dword ptr [ebp + ecx*1 + 02Ch]
cmp eax, dword ptr [esi + 0Ch]
mov dword ptr [ebp + 058h], esi
mov dword ptr [ebp + 054h], eax
je near ptr loc_79f629
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79f5b2
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_79f5b4
loc_79f5b2:
xor edi, edi
loc_79f5b4:
test edi, edi
mov dword ptr [ebp + 074h], edi
je near ptr loc_79f71e
push 0
push dword ptr [ebp + 054h]
mov ecx, edi
push dword ptr [esi + 4]
push dword ptr [esi]
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp + 06Ch], eax
mov ecx, edi
jl near ptr loc_79f728
push esi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
push 1
jl near ptr loc_79f737
mov eax, dword ptr [ebp + 058h]
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
shl ecx, 2
mov edx, edi
mov edi, dword ptr [edx + 8]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, eax
call near ptr sub_784bd1
mov eax, dword ptr [ebp + 074h]
mov ecx, dword ptr [ebx + 018h]
mov edx, dword ptr [ebp + 04Ch]
mov dword ptr [edx + ecx*1], eax
mov dword ptr [ebp + 058h], eax
mov esi, eax
mov eax, dword ptr [ebp + 054h]
loc_79f629:
and dword ptr [ebp + 068h], 0
test eax, eax
jbe near ptr loc_79f6fb
mov eax, dword ptr [ebp + 050h]
mov dword ptr [ebp + 074h], eax
loc_79f63b:
mov edx, dword ptr [ebp + 068h]
cmp edx, 4
mov eax, edx
jae short loc_79f656
mov ecx, dword ptr [ebp + 074h]
loc_79f648:
cmp dword ptr [ecx], -1
jne short loc_79f656
inc eax
add ecx, 4
cmp eax, 4
jb short loc_79f648
loc_79f656:
mov edi, dword ptr [esi + 010h]
and dword ptr [ebp + 06Ch], 0
mov ecx, eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
shl ecx, 2
mov eax, dword ptr [ecx + eax*1]
mov dword ptr [edi + edx*4], eax
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*1]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [ebp + 070h]
or dword ptr [eax + 020h], edx
cmp dword ptr [ebx + 8], 0
jbe short loc_79f6e8
loc_79f68f:
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [ebp + 06Ch]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov edi, dword ptr [edx + 024h]
cmp edi, dword ptr [ecx + eax*1]
jne short loc_79f6dd
fld dword ptr [ebp + 05Ch]
mov eax, dword ptr [ebp + 070h]
fcomp dword ptr ds:[fZero]
and eax, 0FFF7FFFFh
or dword ptr [edx + 020h], eax
mov edi, dword ptr [edx + 020h]
fnstsw ax
test ah, 5
jp short loc_79f6dd
mov eax, 080000h
db 085h,0F8h ; test eax, edi
je short loc_79f6d8
and edi, 0FFF7FFFFh
jmp short loc_79f6da
loc_79f6d8:
or edi, eax
loc_79f6da:
mov dword ptr [edx + 020h], edi
loc_79f6dd:
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
cmp eax, dword ptr [ebx + 8]
jb short loc_79f68f
loc_79f6e8:
inc dword ptr [ebp + 068h]
mov eax, dword ptr [ebp + 068h]
add dword ptr [ebp + 074h], 4
cmp eax, dword ptr [ebp + 054h]
jb near ptr loc_79f63b
loc_79f6fb:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
add dword ptr [ebp + 050h], 010h
cmp eax, dword ptr [ebp + 060h]
jb near ptr loc_79f572
loc_79f70e:
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
xor eax, eax
jmp near ptr loc_79f2dd
loc_79f71e:
mov eax, 08007000Eh
jmp near ptr loc_79f2dd
loc_79f728:
push 1
call near ptr sub_784bd1
mov eax, dword ptr [ebp + 06Ch]
jmp near ptr loc_79f2dd
loc_79f737:
mov ecx, edi
call near ptr sub_784bd1
mov eax, esi
jmp near ptr loc_79f2dd
.text ends
end
