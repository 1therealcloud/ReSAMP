.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern _Znwj:near
extern aDecls:byte
extern aValues:byte
extern sub_78249a:near
extern sub_782811:near
extern sub_782878:near
extern sub_7828c3:near
extern sub_782904:near
extern sub_782b9f:near
extern sub_783256:near
extern sub_79270f:near
extern sub_792cd0:near
extern sub_79353d:near
extern unk_87b430:byte
extern unk_87b438:byte
extern unk_87b44c:byte
extern unk_87b454:byte
extern unk_87b45c:byte
public sub_793567
public loc_793581
public loc_79358a
public loc_793593
public loc_7935b5
public loc_7935be
public loc_7935c6
public loc_7935d5
public loc_7935e1
public loc_7935ff
public loc_793603
public loc_793608
public loc_793659
public loc_793692
public loc_7936af
public loc_7936b1
public loc_7936b7
public loc_7936ba
public loc_7936db
public loc_7936f7
public loc_79370a
public loc_793714
public loc_793743
public loc_79374a
public loc_793756
public loc_793775
public loc_79379e
public loc_7937bd
public loc_7937c6
public loc_7937e2
public loc_7937eb
public loc_793802
public loc_79381e
public loc_793825
public loc_79382b
public loc_793831
public loc_793839
public loc_793851
public loc_793853
public loc_793865
public loc_793875
public loc_79387b
public loc_79388b
public loc_7938a8
public loc_7938af
public loc_7938b6
public loc_7938bf
public loc_7938cf
public loc_7938df
public loc_7938f2
public loc_793916
public loc_793946
public loc_793955
public loc_79396e
public loc_793977
public loc_793983
public loc_793995
public loc_7939ae
public loc_7939c5
public loc_7939c7
public loc_7939cb
public loc_7939e0
public loc_7939ea
public loc_793a09
public loc_793a2a
public loc_793a48
public loc_793a4a
public loc_793a75
public loc_793a77
public loc_793aa2
public loc_793aa4
public loc_793ace
public loc_793ad0
public loc_793b31
public loc_793b4e
public loc_793b73
public loc_793b9d
public loc_793baa
public loc_793bac
public loc_793bb5
public loc_793bb7
public loc_793bb9
public loc_793bc1
.text segment byte public use32 'CODE'
sub_793567:
push ebp
lea ebp, [esp - 068h]
sub esp, 0164h
mov eax, dword ptr [ebp + 078h]
push esi
xor esi, esi
cmp eax, esi
mov dword ptr [ebp + 050h], ecx
je short loc_793581
mov dword ptr [eax], esi
loc_793581:
mov eax, dword ptr [ebp + 07Ch]
cmp eax, esi
je short loc_79358a
mov dword ptr [eax], esi
loc_79358a:
mov eax, dword ptr [ebp + 074h]
xor edx, edx
cmp eax, esi
je short loc_7935c6
loc_793593:
mov ecx, dword ptr [eax + 8]
cmp ecx, esi
je short loc_7935b5
cmp dword ptr [ecx + 4], 0Ch
jne short loc_7935b5
mov ecx, dword ptr [ecx + 010h]
cmp ecx, esi
je short loc_7935b5
cmp dword ptr [ecx + 4], 8
jne short loc_7935b5
mov eax, dword ptr [eax + 0Ch]
inc edx
cmp eax, esi
jne short loc_793593
loc_7935b5:
cmp eax, esi
jne short loc_7935be
cmp edx, 4
jbe short loc_7935c6
loc_7935be:
xor eax, eax
inc eax
jmp near ptr loc_793bb9
loc_7935c6:
push ebx
mov dword ptr [ebp + 054h], esi
mov dword ptr [ebp + 060h], offset unk_87b45c
mov dword ptr [ebp + 05Ch], esi
push edi
loc_7935d5:
mov eax, dword ptr [ebp + 060h]
mov esi, dword ptr [eax - 028h]
mov eax, dword ptr [ebp + 070h]
mov eax, dword ptr [eax + 8]
loc_7935e1:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_793603
test cl, cl
je short loc_7935ff
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_793603
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_7935e1
loc_7935ff:
xor eax, eax
jmp short loc_793608
loc_793603:
sbb eax, eax
sbb eax, -1
loc_793608:
test eax, eax
jne near ptr loc_79388b
or eax, 0FFFFFFFFh
lea edi, [ebp + 028h]
stosd
stosd
stosd
stosd
stosd
push 01Dh
pop eax
lea edi, [ebp + 03Ch]
stosd
stosd
stosd
stosd
stosd
push 5
pop eax
lea edi, [ebp + 014h]
stosd
stosd
stosd
stosd
lea ecx, [ebp - 010h]
stosd
call near ptr sub_782811
lea ecx, [ebp - 034h]
call near ptr sub_782811
mov eax, dword ptr [ebp + 074h]
test eax, eax
mov dword ptr [ebp + 058h], 1
mov dword ptr [ebp + 064h], eax
je near ptr loc_7936db
mov edi, dword ptr [ebp + 060h]
loc_793659:
cmp dword ptr [edi - 8], 0
je short loc_7936ba
mov eax, dword ptr [eax + 8]
mov esi, dword ptr [eax + 010h]
mov eax, dword ptr [edi]
shl eax, 2
lea ecx, [ebp + eax*1 + 014h]
mov edx, dword ptr [ecx]
cmp edx, 5
je near ptr loc_79374a
test edx, edx
jne short loc_793692
mov ebx, dword ptr [esi + 010h]
cmp ebx, 1
je near ptr loc_79374a
cmp ebx, 2
je near ptr loc_79374a
loc_793692:
mov eax, dword ptr [esi + 010h]
test eax, eax
jne short loc_7936af
test edx, edx
je near ptr loc_793756
cmp edx, 1
je near ptr loc_793756
cmp edx, 2
jmp short loc_7936b1
loc_7936af:
cmp eax, edx
loc_7936b1:
je near ptr loc_793756
loc_7936b7:
mov eax, dword ptr [ebp + 064h]
loc_7936ba:
test eax, eax
jne near ptr loc_79387b
mov eax, dword ptr [ebp + 058h]
cmp eax, 5
jae short loc_7936db
mov ecx, dword ptr [ebp + 060h]
shl eax, 5
cmp dword ptr [eax + ecx*1 - 028h], 0
jne near ptr loc_79387b
loc_7936db:
mov ecx, dword ptr [ebp + 060h]
cmp dword ptr [ecx - 024h], 0
je short loc_79370a
mov eax, dword ptr [ecx - 020h]
lea eax, [ebp + eax*4 + 014h]
cmp dword ptr [eax], 5
jne short loc_7936f7
mov edx, dword ptr [ecx - 01Ch]
mov edx, dword ptr [edx]
mov dword ptr [eax], edx
loc_7936f7:
mov eax, dword ptr [ecx - 018h]
lea eax, [ebp + eax*4 + 03Ch]
cmp dword ptr [eax], 01Dh
jne short loc_79370a
mov ecx, dword ptr [ecx - 014h]
mov ecx, dword ptr [ecx]
mov dword ptr [eax], ecx
loc_79370a:
mov ebx, dword ptr [ebp + 060h]
and dword ptr [ebp + 064h], 0
add ebx, -014h
loc_793714:
mov ecx, dword ptr [ebp + 064h]
mov eax, dword ptr [ebx - 8]
lea ecx, [ebp + ecx*4 + 014h]
mov esi, dword ptr [ecx]
push 5
pop edi
cmp esi, edi
je near ptr loc_793831
test esi, esi
jne near ptr loc_793825
mov edx, dword ptr [eax]
cmp edx, 1
je short loc_793743
cmp edx, 2
jne near ptr loc_793825
loc_793743:
mov dword ptr [ecx], edx
jmp near ptr loc_79382b
loc_79374a:
mov edx, dword ptr [esi + 010h]
mov dword ptr [ecx], edx
mov ecx, dword ptr [edi + 4]
mov dword ptr [ebp + eax*1 - 048h], ecx
loc_793756:
mov eax, dword ptr [edi + 8]
shl eax, 2
lea ecx, [ebp + eax*1 + 03Ch]
mov edx, dword ptr [ecx]
cmp edx, 01Dh
jne short loc_793775
mov edx, dword ptr [esi + 014h]
mov dword ptr [ecx], edx
mov ecx, dword ptr [edi + 0Ch]
mov dword ptr [ebp + eax*1 - 048h], ecx
jmp short loc_79379e
loc_793775:
mov ecx, dword ptr [ebp + 050h]
mov dword ptr [ebp + 4], edx
mov eax, dword ptr [esi + 014h]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [edi + 8]
lea eax, [ebp + eax*4 + 03Ch]
push eax
lea eax, [ebp - 034h]
push eax
lea eax, [ebp - 010h]
push eax
call near ptr sub_792cd0
test eax, eax
jl near ptr loc_7936b7
loc_79379e:
mov edx, dword ptr [esi + 010h]
test edx, edx
je short loc_7937eb
mov eax, dword ptr [edi + 010h]
test eax, eax
jge short loc_7937bd
mov ecx, dword ptr [esi + 018h]
not eax
lea eax, [ebp + eax*4 + 028h]
cmp dword ptr [eax], ecx
jbe short loc_7937c6
mov dword ptr [eax], ecx
jmp short loc_7937c6
loc_7937bd:
cmp dword ptr [esi + 018h], eax
jb near ptr loc_7936b7
loc_7937c6:
test edx, edx
je short loc_7937eb
mov eax, dword ptr [edi + 014h]
test eax, eax
jge short loc_7937e2
mov ecx, dword ptr [esi + 01Ch]
not eax
lea eax, [ebp + eax*4 + 028h]
cmp dword ptr [eax], ecx
jbe short loc_7937eb
mov dword ptr [eax], ecx
jmp short loc_7937eb
loc_7937e2:
cmp dword ptr [esi + 01Ch], eax
jb near ptr loc_7936b7
loc_7937eb:
test byte ptr [edi - 4], 020h
je short loc_793802
mov ecx, dword ptr [ebp + 050h]
push esi
call near ptr sub_79270f
test eax, eax
jne near ptr loc_7936b7
loc_793802:
mov eax, dword ptr [ebp + 064h]
mov eax, dword ptr [eax + 0Ch]
inc dword ptr [ebp + 058h]
add edi, 020h
test eax, eax
mov dword ptr [ebp + 064h], eax
jne near ptr loc_793659
jmp near ptr loc_7936ba
loc_79381e:
cmp esi, ecx
je short loc_79382b
add eax, 4
loc_793825:
mov ecx, dword ptr [eax]
cmp ecx, edi
jne short loc_79381e
loc_79382b:
cmp dword ptr [eax], edi
je short loc_793875
jmp short loc_793839
loc_793831:
test eax, eax
je short loc_793839
mov eax, dword ptr [eax]
mov dword ptr [ecx], eax
loc_793839:
mov ecx, dword ptr [ebp + 064h]
mov esi, dword ptr [ebx]
lea ecx, [ebp + ecx*4 + 03Ch]
mov edi, dword ptr [ecx]
cmp edi, 01Dh
mov eax, esi
jne short loc_7938af
test eax, eax
je short loc_793853
mov eax, dword ptr [eax]
loc_793851:
mov dword ptr [ecx], eax
loc_793853:
mov eax, dword ptr [ebp + 064h]
lea eax, [ebp + eax*4 + 028h]
cmp dword ptr [eax], -1
jne short loc_793865
mov dword ptr [eax], 1
loc_793865:
inc dword ptr [ebp + 064h]
add ebx, 020h
cmp dword ptr [ebp + 064h], 5
jb near ptr loc_793714
loc_793875:
cmp dword ptr [ebp + 064h], 5
je short loc_7938bf
loc_79387b:
lea ecx, [ebp - 034h]
call near ptr sub_782878
lea ecx, [ebp - 010h]
call near ptr sub_782878
loc_79388b:
inc dword ptr [ebp + 054h]
mov eax, 0A4h
add dword ptr [ebp + 05Ch], eax
add dword ptr [ebp + 060h], eax
cmp dword ptr [ebp + 05Ch], 031F8h
jb near ptr loc_7935d5
jmp short loc_7938cf
loc_7938a8:
cmp edi, edx
je short loc_7938b6
add eax, 4
loc_7938af:
mov edx, dword ptr [eax]
cmp edx, 01Dh
jne short loc_7938a8
loc_7938b6:
cmp dword ptr [eax], 01Dh
jne short loc_793853
mov eax, dword ptr [esi]
jmp short loc_793851
loc_7938bf:
lea ecx, [ebp - 034h]
call near ptr sub_782878
lea ecx, [ebp - 010h]
call near ptr sub_782878
loc_7938cf:
mov edi, dword ptr [ebp + 054h]
cmp edi, 04Eh
jne short loc_7938df
xor eax, eax
inc eax
jmp near ptr loc_793bb7
loc_7938df:
cmp dword ptr [ebp + 078h], 0
je near ptr loc_793b4e
push 5
lea esi, [ebp - 0FCh]
pop edi
loc_7938f2:
mov ecx, esi
call near ptr sub_782811
add esi, 024h
dec edi
jne short loc_7938f2
mov ebx, dword ptr [ebp + 054h]
xor edi, edi
imul ebx, ebx, 0A4h
lea eax, [ebp - 0E4h]
lea ecx, [ebx + unk_87b44c]
loc_793916:
cmp dword ptr [ecx - 018h], 0
je short loc_793983
mov edx, dword ptr [ecx - 014h]
test edx, edx
mov dword ptr [ebp + 074h], edx
je short loc_793977
mov edx, dword ptr [ecx - 010h]
mov edx, dword ptr [ebp + edx*4 + 014h]
mov dword ptr [eax - 8], edx
mov edx, dword ptr [ecx - 8]
mov edx, dword ptr [ebp + edx*4 + 03Ch]
mov dword ptr [eax - 4], edx
mov edx, dword ptr [ecx]
test edx, edx
jge short loc_793946
not edx
mov edx, dword ptr [ebp + edx*4 + 028h]
loc_793946:
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
test edx, edx
jge short loc_793955
not edx
mov edx, dword ptr [ebp + edx*4 + 028h]
loc_793955:
mov esi, dword ptr [ebp + 074h]
and esi, 0C00h
test edi, edi
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], esi
je short loc_79396e
test byte ptr [ebp + 074h], 020h
jne short loc_793977
loc_79396e:
or esi, 0200h
mov dword ptr [eax + 8], esi
loc_793977:
inc edi
add ecx, 020h
add eax, 024h
cmp edi, 5
jb short loc_793916
loc_793983:
cmp dword ptr [ebp - 0ECh], 1
je short loc_793995
cmp dword ptr [ebp - 0ECh], 2
jne short loc_7939ae
loc_793995:
cmp dword ptr [ebp - 0E0h], 1
jne short loc_7939ae
cmp dword ptr [ebp - 0E4h], 1
jne short loc_7939ae
and dword ptr [ebp - 0ECh], 0
loc_7939ae:
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7939c5
mov ecx, eax
call near ptr sub_782904
mov edi, eax
jmp short loc_7939c7
loc_7939c5:
xor edi, edi
loc_7939c7:
test edi, edi
jne short loc_7939ea
loc_7939cb:
push offset sub_782878
push 5
push 024h
lea eax, [ebp - 0FCh]
push eax
call near ptr sub_79353d
loc_7939e0:
mov eax, 08007000Eh
jmp near ptr loc_793bb7
loc_7939ea:
cmp dword ptr [ebx + unk_87b438], 0
je short loc_793a09
lea ecx, [ebp - 0FCh]
call near ptr sub_7828c3
test eax, eax
mov dword ptr [edi + 020h], eax
je near ptr loc_793b9d
loc_793a09:
lea eax, [edi + 024h]
mov dword ptr [ebp + 074h], eax
lea eax, [ebx + unk_87b454]
cmp dword ptr [eax], 0
je near ptr loc_793b31
mov dword ptr [ebp + 05Ch], eax
lea ebx, [ebp - 0C0h]
mov dword ptr [ebp + 058h], eax
loc_793a2a:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_793a48
push offset aDecls
push 0
push 0
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_793a4a
loc_793a48:
xor eax, eax
loc_793a4a:
test eax, eax
mov ecx, dword ptr [ebp + 074h]
mov dword ptr [ecx], eax
je near ptr loc_793b9d
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_793a75
xor edx, edx
push edx
push edx
push edx
push 1
mov ecx, eax
call near ptr sub_78249a
mov esi, eax
jmp short loc_793a77
loc_793a75:
xor esi, esi
loc_793a77:
test esi, esi
mov dword ptr [ebp + 050h], esi
je near ptr loc_793b9d
mov eax, dword ptr [ebp + 074h]
mov eax, dword ptr [eax]
push 030h
mov dword ptr [eax + 8], esi
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_793aa2
push dword ptr [ebp + 070h]
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_793aa4
loc_793aa2:
xor eax, eax
loc_793aa4:
test eax, eax
mov dword ptr [esi + 014h], eax
je near ptr loc_793b9d
mov ecx, dword ptr [ebp + 05Ch]
mov ecx, dword ptr [ecx]
push 03Ch
mov dword ptr [eax + 018h], ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_793ace
mov ecx, eax
call near ptr sub_782b9f
mov esi, eax
jmp short loc_793ad0
loc_793ace:
xor esi, esi
loc_793ad0:
test esi, esi
je near ptr loc_793b9d
mov eax, dword ptr [ebp + 050h]
mov dword ptr [eax + 018h], esi
or dword ptr [esi + 010h], 0FFFFFFFFh
mov eax, dword ptr [ebx + 4]
imul eax, dword ptr [ebx]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [ebp + 05Ch]
mov dword ptr [esi + 018h], 2
mov eax, dword ptr [eax + 4]
lea ecx, [ebx - 018h]
mov dword ptr [esi + 01Ch], eax
call near ptr sub_7828c3
test eax, eax
mov dword ptr [esi + 020h], eax
je near ptr loc_793b9d
mov eax, dword ptr [ebp + 074h]
mov eax, dword ptr [eax]
add eax, 0Ch
mov dword ptr [ebp + 074h], eax
mov eax, dword ptr [ebp + 058h]
add eax, 020h
add ebx, 024h
cmp dword ptr [eax], 0
mov dword ptr [ebp + 058h], eax
mov dword ptr [ebp + 05Ch], eax
jne near ptr loc_793a2a
loc_793b31:
mov eax, dword ptr [ebp + 078h]
push offset sub_782878
push 5
mov dword ptr [eax], edi
push 024h
lea eax, [ebp - 0FCh]
push eax
call near ptr sub_79353d
mov edi, dword ptr [ebp + 054h]
loc_793b4e:
mov ebx, dword ptr [ebp + 07Ch]
xor esi, esi
cmp ebx, esi
je short loc_793bb5
push 014h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_793b73
push offset aValues
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
mov esi, eax
loc_793b73:
test esi, esi
je short loc_793bc1
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_793baa
push dword ptr [ebp + 070h]
imul edi, edi, 0A4h
push dword ptr [edi + unk_87b430]
mov ecx, eax
push 2
call near ptr sub_783256
jmp short loc_793bac
loc_793b9d:
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
jmp near ptr loc_7939cb
loc_793baa:
xor eax, eax
loc_793bac:
test eax, eax
mov dword ptr [esi + 8], eax
je short loc_793bc1
mov dword ptr [ebx], esi
loc_793bb5:
xor eax, eax
loc_793bb7:
pop edi
pop ebx
loc_793bb9:
pop esi
add ebp, 068h
leave
ret 010h
loc_793bc1:
mov eax, dword ptr [ebp + 078h]
test eax, eax
je near ptr loc_7939e0
mov ecx, dword ptr [eax]
test ecx, ecx
je near ptr loc_7939e0
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp near ptr loc_7939e0
.text ends
end
