.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aBool:byte
extern aDouble:byte
extern aDword:byte
extern aFloat:byte
extern aHalf:byte
extern aInt:byte
extern aMatrix:byte
extern aNull_0:byte
extern aPixelshader:byte
extern aSAmbiguousFunc:byte
extern aSIdentifierRep:byte
extern aSLoopControlVa:byte
extern aString:byte
extern aTexture:byte
extern aUndeclaredIden:byte
extern aValues:byte
extern aVector:byte
extern aVertexshader:byte
extern strcasecmp:near
extern sub_781f55:near
extern sub_78283c:near
extern sub_782b9f:near
extern sub_783256:near
extern sub_7832fe:near
extern sub_7921dc:near
extern sub_792230:near
extern sub_792897:near
extern sub_793be1:near
extern sub_795017:near
extern unk_87ed84:byte
public sub_79665b
public loc_796672
public loc_79667b
public loc_796690
public loc_7966a1
public loc_7966b9
public loc_7966d7
public loc_7966db
public loc_7966e0
public loc_796712
public loc_79672b
public loc_796742
public loc_796757
public loc_79678a
public loc_79679f
public loc_7967bd
public loc_7967c1
public loc_7967c6
public loc_7967ca
public loc_7967cd
public loc_7967d3
public loc_7967f6
public loc_7967fe
public loc_796813
public loc_796831
public loc_796835
public loc_79683a
public loc_79683e
public loc_796841
public loc_796847
public loc_79686a
public loc_796872
public loc_79687d
public loc_79688e
public loc_7968af
public loc_7968e7
public loc_796908
public loc_79691c
public loc_796952
public loc_79695c
public loc_796966
public loc_79697a
public loc_796991
public loc_7969af
public loc_7969b1
public loc_7969db
public loc_7969dd
public loc_7969f1
public loc_7969fe
public loc_796a0b
public loc_796a32
public loc_796a68
public loc_796a7d
public loc_796aa3
public loc_796aa5
public loc_796aa7
public loc_796ab4
public loc_796ae8
public loc_796af1
public loc_796b27
public loc_796b29
public loc_796b30
public loc_796b47
public loc_796b5e
public loc_796b75
public loc_796b8a
public loc_796baf
public loc_796bbb
public loc_796bc3
public loc_796be9
public loc_796c04
public loc_796c1e
public loc_796c3d
public loc_796c63
public loc_796c64
public loc_796c9f
public loc_796ca8
public loc_796d0c
public loc_796d0e
public loc_796d18
public loc_796d5c
public loc_796d5e
public loc_796d93
public loc_796d95
public loc_796db8
public loc_796dba
public loc_796dc1
public loc_796dc8
public loc_796dca
public loc_796dce
public loc_796df0
public loc_796df3
.text segment byte public use32 'CODE'
sub_79665b:
push ebp
mov ebp, esp
sub esp, 0110h
mov eax, dword ptr [ebp + 020h]
xor edx, edx
cmp eax, edx
mov dword ptr [ebp - 8], ecx
je short loc_796672
mov dword ptr [eax], edx
loc_796672:
mov eax, dword ptr [ebp + 024h]
cmp eax, edx
je short loc_79667b
mov dword ptr [eax], edx
loc_79667b:
mov eax, dword ptr [ebp + 018h]
or dword ptr [ebp - 0Ch], 0FFFFFFFFh
cmp eax, edx
push ebx
push esi
push edi
mov dword ptr [ebp - 4], edx
je near ptr loc_796a32
loc_796690:
cmp dword ptr [ebp - 0Ch], edx
je near ptr loc_79688e
mov eax, dword ptr [eax + 018h]
jmp near ptr loc_796872
loc_7966a1:
cmp dword ptr [ebp - 0Ch], edx
je near ptr loc_79687d
mov edi, dword ptr [eax + 8]
mov eax, dword ptr [edi + 014h]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 8]
loc_7966b9:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_7966db
test cl, cl
je short loc_7966d7
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_7966db
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_7966b9
loc_7966d7:
xor eax, eax
jmp short loc_7966e0
loc_7966db:
sbb eax, eax
sbb eax, -1
loc_7966e0:
cmp eax, edx
jne near ptr loc_79686a
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [edi + 010h]
jne near ptr loc_79691c
mov ebx, dword ptr [ebp + 01Ch]
xor esi, esi
test bl, 4
je short loc_796712
mov ecx, dword ptr [ebp - 8]
push ebx
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [edi + 018h]
call near ptr sub_795017
mov esi, eax
loc_796712:
test bl, 8
je short loc_79672b
mov ecx, dword ptr [ebp - 8]
push ebx
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [edi + 018h]
call near ptr sub_793be1
add esi, eax
loc_79672b:
cmp esi, -1
je near ptr loc_79686a
cmp esi, dword ptr [ebp - 0Ch]
jae short loc_796742
and dword ptr [ebp - 4], 0
mov dword ptr [ebp - 0Ch], esi
cmp esi, esi
loc_796742:
jne short loc_796757
cmp dword ptr [ebp - 4], 040h
jae short loc_796757
mov eax, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
mov dword ptr [ebp + eax*4 - 0110h], edi
loc_796757:
cmp dword ptr [ebp - 0Ch], 0
jne near ptr loc_79686a
cmp dword ptr [edi + 02Ch], 0
je near ptr loc_79686a
cmp dword ptr [edi + 028h], 0
jne near ptr loc_79686a
mov eax, dword ptr [ebp + 018h]
mov eax, dword ptr [eax + 01Ch]
test eax, eax
je short loc_7967f6
cmp dword ptr [eax + 010h], 4
jne short loc_7967f6
mov ecx, dword ptr [eax + 018h]
jmp short loc_7967cd
loc_79678a:
mov eax, dword ptr [ecx + 8]
cmp dword ptr [eax + 02Ch], 0
jne short loc_7967ca
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 8]
loc_79679f:
mov bl, byte ptr [eax]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_7967c1
test dl, dl
je short loc_7967bd
mov bl, byte ptr [eax + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_7967c1
inc eax
inc eax
inc esi
inc esi
test dl, dl
jne short loc_79679f
loc_7967bd:
xor eax, eax
jmp short loc_7967c6
loc_7967c1:
sbb eax, eax
sbb eax, -1
loc_7967c6:
test eax, eax
je short loc_7967d3
loc_7967ca:
mov ecx, dword ptr [ecx + 0Ch]
loc_7967cd:
test ecx, ecx
jne short loc_79678a
jmp short loc_7967f6
loc_7967d3:
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 8]
push offset aSLoopControlVa
push 0C06h
push eax
push dword ptr [ebp - 8]
call near ptr sub_792230
add esp, 014h
mov dword ptr [edi + 028h], 1
loc_7967f6:
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax + 0Ch]
jmp short loc_796841
loc_7967fe:
mov eax, dword ptr [ecx + 8]
cmp dword ptr [eax + 02Ch], 0
jne short loc_79683e
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 8]
loc_796813:
mov bl, byte ptr [eax]
mov dl, bl
cmp bl, byte ptr [esi]
jne short loc_796835
test dl, dl
je short loc_796831
mov bl, byte ptr [eax + 1]
mov dl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_796835
inc eax
inc eax
inc esi
inc esi
test dl, dl
jne short loc_796813
loc_796831:
xor eax, eax
jmp short loc_79683a
loc_796835:
sbb eax, eax
sbb eax, -1
loc_79683a:
test eax, eax
je short loc_796847
loc_79683e:
mov ecx, dword ptr [ecx + 0Ch]
loc_796841:
test ecx, ecx
jne short loc_7967fe
jmp short loc_79686a
loc_796847:
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 8]
push offset aSLoopControlVa
push 0C06h
push eax
push dword ptr [ebp - 8]
call near ptr sub_792230
add esp, 014h
mov dword ptr [edi + 028h], 1
loc_79686a:
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 0Ch]
xor edx, edx
loc_796872:
cmp eax, edx
mov dword ptr [ebp - 010h], eax
jne near ptr loc_7966a1
loc_79687d:
mov eax, dword ptr [ebp + 018h]
mov eax, dword ptr [eax + 01Ch]
cmp eax, edx
mov dword ptr [ebp + 018h], eax
jne near ptr loc_796690
loc_79688e:
cmp dword ptr [ebp - 0Ch], -1
je near ptr loc_796a32
test byte ptr [ebp + 01Ch], 4
mov ebx, dword ptr [ebp - 0110h]
je short loc_796908
mov esi, dword ptr [ebx + 018h]
xor edi, edi
inc edi
cmp dword ptr [ebp - 4], edi
jbe short loc_796908
loc_7968af:
mov eax, dword ptr [ebp + edi*4 - 0110h]
mov edx, dword ptr [eax + 018h]
push dword ptr [edx + 020h]
mov ecx, dword ptr [ebp - 8]
push dword ptr [esi + 020h]
call near ptr sub_792897
test eax, eax
je short loc_7968e7
mov ecx, dword ptr [ebp - 8]
push 0
push dword ptr [edx + 024h]
push dword ptr [esi + 01Ch]
push esi
call near ptr sub_793be1
cmp eax, -1
je short loc_7968e7
inc edi
cmp edi, dword ptr [ebp - 4]
jb short loc_7968af
loc_7968e7:
cmp edi, dword ptr [ebp - 4]
jae short loc_796908
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 8]
push offset aSAmbiguousFunc
push 0BFBh
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 014h
loc_796908:
mov edi, dword ptr [ebp + 020h]
test edi, edi
je short loc_79697a
test byte ptr [ebp + 01Ch], 2
mov eax, dword ptr [ebx + 018h]
je short loc_796966
mov dword ptr [edi], eax
jmp short loc_79697a
loc_79691c:
test byte ptr [ebp + 01Ch], 5
je short loc_796952
mov eax, dword ptr [ebp + 8]
push dword ptr [eax*4 + unk_87ed84]
mov eax, dword ptr [edi + 010h]
push dword ptr [eax*4 + unk_87ed84]
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 8]
push offset aSIdentifierRep
push 0BBDh
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 01Ch
loc_796952:
mov eax, dword ptr [ebp + 020h]
test eax, eax
je short loc_79695c
and dword ptr [eax], 0
loc_79695c:
mov eax, 080004005h
jmp near ptr loc_796df3
loc_796966:
test eax, eax
je short loc_79697a
push eax
call near ptr sub_781f55
test eax, eax
mov dword ptr [edi], eax
je near ptr loc_796dc1
loc_79697a:
cmp dword ptr [ebp + 024h], 0
je near ptr loc_796dca
xor ebx, ebx
cmp dword ptr [ebp - 4], ebx
mov dword ptr [ebp + 020h], ebx
lea esi, [ebp + 020h]
jbe short loc_7969f1
loc_796991:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7969af
push offset aValues
push 0
push 0
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_7969b1
loc_7969af:
xor eax, eax
loc_7969b1:
test eax, eax
mov dword ptr [esi], eax
je short loc_7969fe
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7969db
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + ebx*4 - 0110h]
push dword ptr [ecx + 024h]
mov ecx, eax
push 2
call near ptr sub_783256
jmp short loc_7969dd
loc_7969db:
xor eax, eax
loc_7969dd:
test eax, eax
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 8], eax
je short loc_7969fe
mov esi, dword ptr [esi]
add esi, 0Ch
inc ebx
cmp ebx, dword ptr [ebp - 4]
jb short loc_796991
loc_7969f1:
mov eax, dword ptr [ebp + 024h]
mov ecx, dword ptr [ebp + 020h]
mov dword ptr [eax], ecx
jmp near ptr loc_796dca
loc_7969fe:
mov ecx, dword ptr [ebp + 020h]
test ecx, ecx
je short loc_796a0b
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_796a0b:
test edi, edi
je near ptr loc_796dc1
test byte ptr [ebp + 01Ch], 2
jne near ptr loc_796dc1
mov ecx, dword ptr [edi]
test ecx, ecx
je near ptr loc_796dc1
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp near ptr loc_796dc1
loc_796a32:
test byte ptr [ebp + 01Ch], 2
jne near ptr loc_796dce
cmp dword ptr [ebp + 024h], edx
jne near ptr loc_796dce
cmp dword ptr [ebp + 8], edx
jne near ptr loc_796d18
mov esi, dword ptr [ebp + 0Ch]
push offset aDword
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796a68
push 4
jmp short loc_796a7d
loc_796a68:
push offset aFloat
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796ab4
push 0Bh
loc_796a7d:
mov edi, dword ptr [ebp + 020h]
test edi, edi
pop esi
je near ptr loc_796dca
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796aa3
push 0
push 1
push 1
push esi
push 0
jmp near ptr loc_796baf
loc_796aa3:
xor eax, eax
loc_796aa5:
mov dword ptr [edi], eax
loc_796aa7:
test eax, eax
jne near ptr loc_796dca
jmp near ptr loc_796dc1
loc_796ab4:
push offset aVector
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796af1
mov esi, dword ptr [ebp + 020h]
test esi, esi
je near ptr loc_796dca
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796b27
push 0
push 4
push 1
push 0Bh
push 1
loc_796ae8:
mov ecx, eax
call near ptr sub_78283c
jmp short loc_796b29
loc_796af1:
push offset aMatrix
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796b30
mov esi, dword ptr [ebp + 020h]
test esi, esi
je near ptr loc_796dca
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796b27
push 0
push 4
push 4
push 0Bh
push 2
jmp short loc_796ae8
loc_796b27:
xor eax, eax
loc_796b29:
mov dword ptr [esi], eax
jmp near ptr loc_796aa7
loc_796b30:
push offset aString
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796b47
push 0Eh
jmp short loc_796b8a
loc_796b47:
push offset aTexture
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796b5e
push 0Fh
jmp short loc_796b8a
loc_796b5e:
push offset aPixelshader
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796b75
push 019h
jmp short loc_796b8a
loc_796b75:
push offset aVertexshader
push dword ptr [esi + 8]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_796bbb
push 01Ah
loc_796b8a:
mov edi, dword ptr [ebp + 020h]
test edi, edi
pop esi
je near ptr loc_796dca
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je near ptr loc_796aa3
push 0
push 1
push 1
push esi
push 3
loc_796baf:
mov ecx, eax
call near ptr sub_78283c
jmp near ptr loc_796aa5
loc_796bbb:
mov ebx, dword ptr [esi + 8]
mov eax, ebx
lea esi, [eax + 1]
loc_796bc3:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_796bc3
sub eax, esi
cmp eax, 4
push 3
pop ecx
jb short loc_796be9
mov esi, dword ptr [ebx]
mov edx, offset aBool
cmp esi, dword ptr [edx]
jne short loc_796be9
xor esi, esi
add ebx, 4
sub eax, 4
jmp short loc_796c64
loc_796be9:
cmp eax, ecx
jb short loc_796c04
mov edi, offset aInt
mov esi, ebx
xor edx, edx
repe cmpsb
jne short loc_796c04
add ebx, 3
push 4
sub eax, 3
jmp short loc_796c63
loc_796c04:
cmp eax, 4
jb short loc_796c1e
mov edx, dword ptr [ebx]
mov ecx, offset aHalf
cmp edx, dword ptr [ecx]
jne short loc_796c1e
add ebx, 4
push 0Ah
sub eax, 4
jmp short loc_796c63
loc_796c1e:
cmp eax, 5
jb short loc_796c3d
push 5
pop ecx
mov edi, offset aFloat
mov esi, ebx
xor edx, edx
repe cmpsb
jne short loc_796c3d
add ebx, 5
push 0Bh
sub eax, 5
jmp short loc_796c63
loc_796c3d:
cmp eax, 6
jb near ptr loc_796dce
push 3
pop ecx
mov edi, offset aDouble
mov esi, ebx
xor edx, edx
db 066h,0F3h,0A7h ; repe cmpsw word ptr [esi], word ptr es:[edi]
jne near ptr loc_796dce
add ebx, 6
push 0Ch
sub eax, 6
loc_796c63:
pop esi
loc_796c64:
cmp eax, 1
jne short loc_796ca8
mov al, byte ptr [ebx]
cmp al, 031h
jl near ptr loc_796dce
cmp al, 035h
jge near ptr loc_796dce
cmp dword ptr [ebp + 020h], 0
je near ptr loc_796dca
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796d0c
movsx ecx, byte ptr [ebx]
push 0
sub ecx, 030h
push ecx
push 1
push esi
push 1
loc_796c9f:
mov ecx, eax
call near ptr sub_78283c
jmp short loc_796d0e
loc_796ca8:
cmp eax, 3
jne near ptr loc_796dce
mov al, byte ptr [ebx]
cmp al, 031h
jl near ptr loc_796dce
cmp al, 035h
jge near ptr loc_796dce
cmp byte ptr [ebx + 1], 078h
jne near ptr loc_796dce
mov al, byte ptr [ebx + 2]
cmp al, 031h
jl near ptr loc_796dce
cmp al, 035h
jge near ptr loc_796dce
cmp dword ptr [ebp + 020h], 0
je near ptr loc_796dca
push 024h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796d0c
movsx ecx, byte ptr [ebx + 2]
push 0
sub ecx, 030h
push ecx
movsx ecx, byte ptr [ebx]
sub ecx, 030h
push ecx
push esi
push 2
jmp short loc_796c9f
loc_796d0c:
xor eax, eax
loc_796d0e:
mov ecx, dword ptr [ebp + 020h]
mov dword ptr [ecx], eax
jmp near ptr loc_796aa7
loc_796d18:
cmp dword ptr [ebp + 8], 1
jne near ptr loc_796dce
mov eax, dword ptr [ebp + 0Ch]
mov esi, dword ptr [eax + 8]
push 5
mov edi, offset aNull_0
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_796dce
mov ebx, dword ptr [ebp + 020h]
test ebx, ebx
je near ptr loc_796dca
push 03Ch
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796d5c
mov ecx, eax
call near ptr sub_782b9f
mov esi, eax
jmp short loc_796d5e
loc_796d5c:
xor esi, esi
loc_796d5e:
test esi, esi
je short loc_796dc1
and dword ptr [esi + 018h], 0
xor edi, edi
inc edi
push 024h
mov dword ptr [esi + 014h], edi
mov dword ptr [esi + 01Ch], 0202h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796d93
push 0200h
push edi
push edi
push 0Dh
push 3
mov ecx, eax
call near ptr sub_78283c
jmp short loc_796d95
loc_796d93:
xor eax, eax
loc_796d95:
test eax, eax
mov dword ptr [esi + 020h], eax
je short loc_796dc1
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_796db8
push dword ptr [ebp + 0Ch]
mov ecx, eax
push 0
push 5
call near ptr sub_7832fe
jmp short loc_796dba
loc_796db8:
xor eax, eax
loc_796dba:
test eax, eax
mov dword ptr [esi + 024h], eax
jne short loc_796dc8
loc_796dc1:
mov eax, 08007000Eh
jmp short loc_796df3
loc_796dc8:
mov dword ptr [ebx], esi
loc_796dca:
xor eax, eax
jmp short loc_796df3
loc_796dce:
test byte ptr [ebp + 01Ch], 1
je short loc_796df0
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 8]
push offset aUndeclaredIden
push 0BBCh
push eax
push dword ptr [ebp - 8]
call near ptr sub_7921dc
add esp, 014h
loc_796df0:
xor eax, eax
inc eax
loc_796df3:
pop edi
pop esi
pop ebx
leave
ret 020h
.text ends
end
