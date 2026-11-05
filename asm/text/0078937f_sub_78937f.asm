.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_785538:near
public sub_78937f
public loc_789396
public loc_7893ab
public loc_7893b2
public loc_7893d0
public loc_7893e5
public loc_7893f4
public loc_7893fb
public loc_789422
public loc_789428
public loc_789434
public loc_78943f
public loc_78945c
public loc_78947e
public loc_7894a4
public loc_7894af
public loc_7894d7
public loc_7894e2
public loc_7894f0
public loc_78950c
public loc_789512
public loc_789515
public loc_789525
public loc_789533
public loc_789599
public loc_7895bf
public loc_7895d0
public loc_7895df
public loc_7895f0
public loc_7895fe
public loc_78961a
public loc_789620
public loc_789637
public loc_789641
public loc_789648
public loc_789667
public loc_789672
public loc_789678
public loc_78967e
public loc_789685
public loc_789699
public loc_7896ad
public loc_7896b0
public loc_7896b6
public loc_7896c1
.text segment byte public use32 'CODE'
sub_78937f:
push ebp
mov ebp, esp
sub esp, 024h
push ebx
push esi
mov esi, ecx
push edi
xor edx, edx
xor ecx, ecx
or edi, 0FFFFFFFFh
cmp dword ptr [esi + 4], edx
jbe short loc_7893ab
loc_789396:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + ecx*4]
inc ecx
mov dword ptr [eax + 028h], edi
mov dword ptr [eax + 02Ch], edx
mov dword ptr [eax + 030h], edx
cmp ecx, dword ptr [esi + 4]
jb short loc_789396
loc_7893ab:
xor ecx, ecx
cmp dword ptr [esi + 8], edx
jbe short loc_7893d0
loc_7893b2:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
inc ecx
mov dword ptr [eax + 02Ch], edi
mov dword ptr [eax + 030h], edi
mov dword ptr [eax + 034h], edi
mov dword ptr [eax + 038h], edi
mov dword ptr [eax + 03Ch], edx
mov dword ptr [eax + 040h], edx
cmp ecx, dword ptr [esi + 8]
jb short loc_7893b2
loc_7893d0:
cmp dword ptr [esi + 040h], edx
mov dword ptr [ebp - 010h], edx
je near ptr loc_7894a4
xor ebx, ebx
xor eax, eax
cmp dword ptr [esi + 4], ebx
jbe short loc_7893f4
loc_7893e5:
mov ecx, dword ptr [esi + 010h]
mov ecx, dword ptr [ecx + eax*4]
inc eax
mov dword ptr [ecx + 010h], ebx
cmp eax, dword ptr [esi + 4]
jb short loc_7893e5
loc_7893f4:
xor edi, edi
cmp dword ptr [esi + 8], ebx
jbe short loc_789428
loc_7893fb:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + edi*4]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax + 4]
test dl, 020h
jne short loc_789422
test dl, 2
je short loc_789422
mov ecx, dword ptr [ecx + 8]
inc ecx
cmp dword ptr [eax + 010h], ecx
jae short loc_789422
mov dword ptr [eax + 010h], ecx
loc_789422:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_7893fb
loc_789428:
mov edx, dword ptr [esi + 4]
xor eax, eax
cmp edx, ebx
jbe short loc_78943f
mov ecx, dword ptr [esi + 010h]
loc_789434:
mov edi, dword ptr [ecx]
add eax, dword ptr [edi + 010h]
add ecx, 4
dec edx
jne short loc_789434
loc_78943f:
shl eax, 4
mov edi, eax
push edi
call near ptr _Znwj
cmp eax, ebx
pop ecx
mov dword ptr [ebp - 010h], eax
jne short loc_78945c
mov eax, 08007000Eh
jmp near ptr loc_7896c1
loc_78945c:
mov ecx, edi
mov edi, dword ptr [ebp - 010h]
mov edx, ecx
shr ecx, 2
or eax, 0FFFFFFFFh
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor ecx, ecx
xor edx, edx
cmp dword ptr [esi + 4], ebx
jbe short loc_7894a4
mov eax, dword ptr [esi + 010h]
loc_78947e:
mov eax, dword ptr [eax + edx*4]
mov edi, dword ptr [eax + 010h]
mov ebx, ecx
shl ebx, 4
add ebx, dword ptr [ebp - 010h]
neg edi
sbb edi, edi
and edi, ebx
mov dword ptr [eax + 020h], edi
mov eax, dword ptr [esi + 010h]
mov edi, dword ptr [eax + edx*4]
add ecx, dword ptr [edi + 010h]
inc edx
cmp edx, dword ptr [esi + 4]
jb short loc_78947e
loc_7894a4:
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe near ptr loc_789641
loc_7894af:
mov eax, dword ptr [esi + 018h]
mov ebx, dword ptr [eax + edi*4]
test ebx, ebx
mov dword ptr [ebp - 8], ebx
je near ptr loc_789637
mov ecx, ebx
call near ptr sub_785538
test eax, eax
jne near ptr loc_789637
and dword ptr [ebp - 4], eax
cmp dword ptr [ebx + 4], eax
jbe short loc_789525
loc_7894d7:
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + ecx*4]
jmp short loc_789515
loc_7894e2:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 038h]
jae short loc_7894f0
mov dword ptr [eax + 038h], edi
loc_7894f0:
inc dword ptr [eax + 040h]
cmp dword ptr [eax + 4], -1
mov dword ptr [eax + 03Ch], edi
je short loc_789512
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
cmp edi, dword ptr [ecx + 028h]
jae short loc_78950c
mov dword ptr [ecx + 028h], edi
loc_78950c:
inc dword ptr [ecx + 030h]
mov dword ptr [ecx + 02Ch], edi
loc_789512:
mov eax, dword ptr [eax + 4]
loc_789515:
cmp eax, -1
jne short loc_7894e2
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 4]
jb short loc_7894d7
loc_789525:
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [ebx + 0Ch], 0
jbe near ptr loc_789637
loc_789533:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [eax + 02Ch], edi
cmp dword ptr [esi + 040h], 0
mov dword ptr [ebp - 020h], ecx
je near ptr loc_789620
mov edx, dword ptr [ecx + 020h]
test edx, edx
je near ptr loc_789620
mov ebx, dword ptr [eax + 8]
mov ecx, dword ptr [eax + 0Ch]
lea ecx, [ecx + ebx*4]
shl ecx, 2
mov dword ptr [ebp - 024h], ecx
mov ecx, dword ptr [ecx + edx*1]
cmp ecx, -1
je short loc_7895df
mov edx, dword ptr [esi + 018h]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ecx + 0Ch]
and dword ptr [ebp - 4], 0
test edx, edx
mov dword ptr [ebp - 018h], edx
jbe short loc_7895df
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [ebp - 01Ch], ecx
mov dword ptr [ebp - 014h], ecx
loc_789599:
mov ecx, dword ptr [ebp - 014h]
mov edx, dword ptr [ecx]
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [eax]
cmp edx, dword ptr [ecx]
jne short loc_7895bf
mov edx, dword ptr [eax + 4]
cmp edx, dword ptr [ecx + 4]
jne short loc_7895bf
cmp ebx, dword ptr [ecx + 8]
jne short loc_7895bf
mov edx, dword ptr [eax + 0Ch]
cmp edx, dword ptr [ecx + 0Ch]
je short loc_7895d0
loc_7895bf:
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 4]
add dword ptr [ebp - 014h], 4
cmp ecx, dword ptr [ebp - 018h]
jb short loc_789599
jmp short loc_7895df
loc_7895d0:
mov edx, dword ptr [ebp - 01Ch]
mov ebx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + ebx*4]
mov dword ptr [eax + 030h], edx
mov dword ptr [ecx + 034h], edi
loc_7895df:
mov ecx, dword ptr [ebp - 020h]
mov ecx, dword ptr [ecx + 020h]
mov edx, dword ptr [ebp - 024h]
mov ebx, dword ptr [ebp - 8]
mov dword ptr [edx + ecx*1], edi
jmp short loc_789620
loc_7895f0:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 038h]
jae short loc_7895fe
mov dword ptr [eax + 038h], edi
loc_7895fe:
inc dword ptr [eax + 040h]
cmp dword ptr [eax + 4], -1
mov dword ptr [eax + 03Ch], edi
je short loc_789620
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
cmp edi, dword ptr [ecx + 028h]
jae short loc_78961a
mov dword ptr [ecx + 028h], edi
loc_78961a:
inc dword ptr [ecx + 030h]
mov dword ptr [ecx + 02Ch], edi
loc_789620:
mov eax, dword ptr [eax + 4]
cmp eax, -1
jne short loc_7895f0
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_789533
loc_789637:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb near ptr loc_7894af
loc_789641:
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_78967e
loc_789648:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
cmp dword ptr [eax + 4], -1
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
jne short loc_789678
mov edx, dword ptr [ecx + 028h]
cmp dword ptr [eax + 038h], edx
jbe short loc_789667
mov dword ptr [eax + 038h], edx
loc_789667:
mov edx, dword ptr [ecx + 02Ch]
cmp dword ptr [eax + 03Ch], edx
jae short loc_789672
mov dword ptr [eax + 03Ch], edx
loc_789672:
mov ecx, dword ptr [ecx + 030h]
add dword ptr [eax + 040h], ecx
loc_789678:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_789648
loc_78967e:
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_7896b6
loc_789685:
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + edi*4]
mov edx, dword ptr [eax + 030h]
cmp edx, -1
jne short loc_789699
and dword ptr [eax + 030h], 0
jmp short loc_7896b0
loc_789699:
mov ecx, dword ptr [ecx + edx*4]
mov edx, dword ptr [ecx + 03Ch]
cmp dword ptr [ecx + 038h], edx
jne short loc_7896ad
mov ecx, dword ptr [ecx + 02Ch]
inc ecx
mov dword ptr [eax + 030h], ecx
jmp short loc_7896b0
loc_7896ad:
mov dword ptr [eax + 030h], edx
loc_7896b0:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_789685
loc_7896b6:
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
pop ecx
xor eax, eax
loc_7896c1:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
