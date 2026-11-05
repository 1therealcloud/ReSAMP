.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:near
extern _ZdlPv:near
extern _Znwj:near
extern aExpressionTooC:byte
extern sub_785538:near
extern sub_7855e7:near
extern sub_78937f:near
extern sub_7899a1:near
public sub_7902d8
public loc_7902f2
public loc_790316
public loc_790328
public loc_79032e
public loc_79033a
public loc_79036f
public loc_79038c
public loc_790392
public loc_7903e0
public loc_7903f4
public loc_790404
public loc_790414
public loc_79041c
public loc_790430
public loc_790455
public loc_790458
public loc_79047c
public loc_790480
public loc_790492
public loc_790495
public loc_79049d
public loc_7904a6
public loc_790500
public loc_790519
public loc_790521
public loc_79052a
public loc_790540
public loc_790547
public loc_790555
public loc_790589
public loc_790593
public loc_7905a4
public loc_7905b8
public loc_7905e3
public loc_7905ee
public loc_7905f2
public loc_7905fc
public loc_790601
public loc_79063f
public loc_790643
public loc_79064f
public loc_790665
public loc_790684
public loc_790698
public loc_7906be
public loc_7906c6
public loc_7906d5
public loc_7906e5
public loc_7906f0
public loc_7906f6
public loc_790718
public loc_790727
public loc_79074e
public loc_790763
public loc_79079d
public loc_7907bf
public loc_7907d2
public loc_7907db
public loc_7907e8
public loc_7907ff
public loc_790816
public loc_79081a
public loc_79082c
public loc_79082f
public loc_790837
public loc_79083d
public loc_790853
public loc_790875
public loc_79087a
public loc_790884
public loc_790888
public loc_79088d
public loc_7908ac
.text segment byte public use32 'CODE'
sub_7902d8:
push ebp
mov ebp, esp
sub esp, 064h
push esi
xor edx, edx
cmp dword ptr [ebp + 0Ch], edx
mov esi, ecx
mov dword ptr [ebp - 018h], esi
jne short loc_7902f2
xor eax, eax
jmp near ptr loc_7908ac
loc_7902f2:
mov eax, dword ptr [esi + 010h]
push ebx
mov ebx, dword ptr [ebp + 8]
mov eax, dword ptr [eax + ebx*4]
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [esi + 8]
cmp ecx, edx
push edi
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 8], edx
mov dword ptr [ebp - 030h], edx
jbe short loc_79032e
mov edi, dword ptr [esi + 014h]
loc_790316:
mov edx, dword ptr [edi]
cmp ebx, dword ptr [edx]
jne short loc_790328
mov edx, dword ptr [edx + 8]
cmp dword ptr [ebp - 030h], edx
ja short loc_790328
inc edx
mov dword ptr [ebp - 030h], edx
loc_790328:
add edi, 4
dec ecx
jne short loc_790316
loc_79032e:
cmp dword ptr [ebp + 010h], 0
je short loc_79033a
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax + 8], ecx
loc_79033a:
mov edi, dword ptr [ebp - 030h]
shl edi, 2
push edi
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
mov dword ptr [ebp - 044h], ebx
je near ptr loc_790888
mov ecx, edi
mov edx, ecx
shr ecx, 2
xor eax, eax
mov edi, ebx
rep stosd
mov ecx, edx
and ecx, 3
xor edx, edx
rep stosb
cmp dword ptr [esi + 8], edx
jbe short loc_790392
loc_79036f:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ebp + 8]
cmp ecx, dword ptr [eax]
jne short loc_79038c
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
lea ecx, [ebx + ecx*4]
cmp dword ptr [ecx], eax
ja short loc_79038c
inc eax
mov dword ptr [ecx], eax
loc_79038c:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_79036f
loc_790392:
mov ebx, dword ptr [ebp + 0Ch]
mov edi, ebx
shl edi, 4
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 010h], eax
je near ptr loc_790888
mov eax, ebx
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
je near ptr loc_790888
mov ecx, edi
mov edi, dword ptr [ebp - 010h]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor ecx, ecx
test ebx, ebx
jbe short loc_7903f4
xor edi, edi
loc_7903e0:
xor edx, edx
mov eax, edi
div ebx
mov eax, dword ptr [ebp - 8]
add edi, 7
mov dword ptr [eax + ecx*4], edx
inc ecx
cmp ecx, ebx
jb short loc_7903e0
loc_7903f4:
mov ecx, esi
call near ptr sub_78937f
xor edi, edi
xor eax, eax
cmp dword ptr [esi + 8], edi
jbe short loc_790414
loc_790404:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
or dword ptr [ecx + 01Ch], 0FFFFFFFFh
inc eax
cmp eax, dword ptr [esi + 8]
jb short loc_790404
loc_790414:
cmp dword ptr [esi + 0Ch], edi
mov dword ptr [ebp - 4], edi
ja short loc_790458
loc_79041c:
cmp dword ptr [ebp + 010h], edi
je near ptr loc_790884
xor edx, edx
cmp dword ptr [esi + 8], edi
jbe near ptr loc_790884
loc_790430:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ebp + 8]
cmp ecx, dword ptr [eax]
jne near ptr loc_79087a
mov ecx, dword ptr [eax + 01Ch]
cmp ecx, -1
je near ptr loc_790875
mov dword ptr [eax + 8], ecx
jmp near ptr loc_79087a
loc_790455:
mov ebx, dword ptr [ebp + 0Ch]
loc_790458:
cmp dword ptr [ebp + 010h], 0
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 01Ch], edi
jne short loc_7904a6
and dword ptr [ebp - 030h], 0
test eax, eax
jbe short loc_79049d
test ebx, ebx
jbe short loc_79049d
mov edx, dword ptr [ebp - 010h]
mov dword ptr [ebp - 038h], ebx
loc_79047c:
xor ecx, ecx
mov eax, edx
loc_790480:
mov ebx, dword ptr [eax]
cmp ebx, dword ptr [ebp - 4]
jae short loc_790492
inc ecx
add eax, 4
cmp ecx, 4
jb short loc_790480
jmp short loc_790495
loc_790492:
inc dword ptr [ebp - 030h]
loc_790495:
add edx, 010h
dec dword ptr [ebp - 038h]
jne short loc_79047c
loc_79049d:
mov eax, dword ptr [ebp - 030h]
mov dword ptr [edi + 024h], eax
mov dword ptr [edi + 02Ch], eax
loc_7904a6:
mov ecx, edi
call near ptr sub_785538
test eax, eax
jne near ptr loc_79083d
mov ecx, edi
call near ptr sub_7855e7
and dword ptr [ebp - 028h], 0
mov ecx, edi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_790547
test byte ptr [esi + 090h], 6
je short loc_790540
xor eax, eax
cmp dword ptr [edi + 0Ch], eax
mov dword ptr [ebp - 02Ch], eax
mov dword ptr [ebp - 028h], eax
jbe short loc_79052a
mov ecx, dword ptr [edi + 8]
mov edx, dword ptr [ecx]
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ebp - 040h], edx
mov edx, dword ptr [edi + 010h]
mov dword ptr [ebp - 030h], ecx
sub edx, ecx
mov ecx, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 038h], ecx
loc_790500:
mov ebx, dword ptr [ebp - 030h]
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [eax + ecx*4]
mov ebx, dword ptr [edx + ebx*1]
mov ecx, dword ptr [ecx + 0Ch]
mov ebx, dword ptr [eax + ebx*4]
cmp dword ptr [ebx + 0Ch], ecx
jne short loc_790519
inc dword ptr [ebp - 02Ch]
loc_790519:
cmp dword ptr [ebp - 040h], ecx
jne short loc_790521
inc dword ptr [ebp - 028h]
loc_790521:
add dword ptr [ebp - 030h], 4
dec dword ptr [ebp - 038h]
jne short loc_790500
loc_79052a:
mov eax, dword ptr [edi + 0Ch]
lea ecx, [eax - 1]
cmp dword ptr [ebp - 02Ch], ecx
jae short loc_790540
cmp dword ptr [ebp - 028h], eax
je short loc_790540
and dword ptr [ebp - 028h], 0
jmp short loc_790547
loc_790540:
mov dword ptr [ebp - 028h], 1
loc_790547:
and dword ptr [ebp - 030h], 0
cmp dword ptr [edi + 0Ch], 0
jbe near ptr loc_7907ff
loc_790555:
mov eax, dword ptr [ebp - 030h]
mov ecx, dword ptr [edi + 010h]
mov esi, dword ptr [esi + 014h]
mov edx, dword ptr [ebp + 8]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
mov ecx, dword ptr [esi + ecx*4]
cmp edx, dword ptr [ecx]
mov dword ptr [ebp - 02Ch], ecx
jne near ptr loc_7907e8
mov ecx, dword ptr [ecx + 01Ch]
cmp ecx, -1
je short loc_7905b8
mov ebx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp - 8]
xor eax, eax
test ebx, ebx
jbe short loc_790593
loc_790589:
cmp dword ptr [edx + eax*4], ecx
je short loc_790593
inc eax
cmp eax, ebx
jb short loc_790589
loc_790593:
lea ecx, [ebx - 1]
cmp eax, ecx
jae short loc_7905a4
lea edi, [edx + eax*4]
lea esi, [edi + 4]
sub ecx, eax
rep movsd
loc_7905a4:
mov eax, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [eax + 01Ch]
mov eax, ebx
shl eax, 2
mov dword ptr [eax + edx*1 - 4], ecx
jmp near ptr loc_7907e8
loc_7905b8:
cmp dword ptr [ebp - 028h], 0
je short loc_790601
mov ecx, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [eax + ecx*1]
mov esi, dword ptr [esi + eax*4]
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [esi]
jne short loc_790601
mov edx, dword ptr [esi + 01Ch]
cmp edx, -1
je short loc_790601
mov eax, dword ptr [ebp - 8]
xor ecx, ecx
cmp dword ptr [ebp + 0Ch], ecx
jbe short loc_7905ee
loc_7905e3:
cmp dword ptr [eax + ecx*4], edx
je short loc_7905ee
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
jb short loc_7905e3
loc_7905ee:
test ecx, ecx
jbe short loc_7905fc
loc_7905f2:
mov edx, dword ptr [eax + ecx*4 - 4]
mov dword ptr [eax + ecx*4], edx
dec ecx
jne short loc_7905f2
loc_7905fc:
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [eax], ecx
loc_790601:
mov eax, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [ebp - 044h]
mov ecx, dword ptr [edx + ecx*4]
mov esi, dword ptr [ebp - 014h]
xor edx, edx
inc edx
dec esi
cmp edx, ecx
sbb ebx, ebx
not ebx
and ebx, esi
cmp edx, ecx
mov edx, dword ptr [eax + 03Ch]
mov eax, dword ptr [eax + 02Ch]
mov dword ptr [ebp - 03Ch], ecx
sbb ecx, ecx
or dword ptr [ebp - 034h], 0FFFFFFFFh
and ecx, 2
xor esi, esi
dec ecx
cmp edx, eax
mov dword ptr [ebp - 038h], esi
jbe short loc_79063f
mov dword ptr [ebp - 040h], edx
jmp short loc_790643
loc_79063f:
inc eax
mov dword ptr [ebp - 040h], eax
loc_790643:
cmp dword ptr [ebp + 0Ch], esi
mov dword ptr [ebp - 024h], esi
jbe near ptr loc_790853
loc_79064f:
mov edx, dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + edx*4]
xor edx, edx
cmp dword ptr [ebp - 014h], edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 020h], edx
jbe short loc_7906be
loc_790665:
mov esi, dword ptr [ebp - 020h]
cmp esi, dword ptr [ebp - 03Ch]
jae short loc_7906c6
cmp edx, dword ptr [ebp - 014h]
jae short loc_7906be
mov esi, edx
imul esi, ecx
mov edi, ebx
add edi, esi
lea esi, [edi + eax*4]
mov edi, dword ptr [ebp - 010h]
lea esi, [edi + esi*4]
loc_790684:
mov edi, dword ptr [esi]
cmp edi, dword ptr [ebp - 4]
jbe short loc_790698
mov edi, ecx
shl edi, 2
inc edx
add esi, edi
cmp edx, dword ptr [ebp - 014h]
jb short loc_790684
loc_790698:
cmp edx, dword ptr [ebp - 014h]
jae short loc_7906be
mov esi, dword ptr [ebp - 020h]
mov edi, edx
imul edi, ecx
add edi, ebx
mov dword ptr [ebp + esi*4 - 054h], edi
mov edi, edx
sub edi, esi
shl edi, 018h
add dword ptr [ebp - 0Ch], edi
inc edx
inc dword ptr [ebp - 020h]
cmp edx, dword ptr [ebp - 014h]
jb short loc_790665
loc_7906be:
mov edx, dword ptr [ebp - 03Ch]
cmp dword ptr [ebp - 020h], edx
jb short loc_790718
loc_7906c6:
mov edi, dword ptr [ebp - 014h]
test edi, edi
jbe short loc_7906f6
shl eax, 4
add eax, dword ptr [ebp - 010h]
mov esi, eax
loc_7906d5:
mov eax, dword ptr [esi]
cmp eax, dword ptr [ebp - 4]
ja short loc_7906e5
add dword ptr [ebp - 0Ch], 010000h
jmp short loc_7906f0
loc_7906e5:
sub eax, dword ptr [ebp - 040h]
cdq
xor eax, edx
sub eax, edx
add dword ptr [ebp - 0Ch], eax
loc_7906f0:
add esi, 4
dec edi
jne short loc_7906d5
loc_7906f6:
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 034h], eax
jbe short loc_790718
mov eax, dword ptr [ebp - 024h]
lea esi, [ebp - 054h]
lea edi, [ebp - 064h]
movsd
movsd
movsd
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [ebp - 0Ch]
test eax, eax
mov dword ptr [ebp - 034h], eax
movsd
je short loc_790727
loc_790718:
inc dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 024h]
cmp eax, dword ptr [ebp + 0Ch]
jb near ptr loc_79064f
loc_790727:
cmp dword ptr [ebp - 034h], -1
je near ptr loc_790853
mov esi, dword ptr [ebp - 038h]
mov eax, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp - 8]
lea ecx, [eax - 1]
cmp esi, ecx
lea edi, [edx + esi*4]
mov ebx, dword ptr [edi]
jae short loc_79074e
sub ecx, dword ptr [ebp - 038h]
lea esi, [edi + 4]
rep movsd
loc_79074e:
shl eax, 2
mov dword ptr [eax + edx*1 - 4], ebx
mov eax, dword ptr [ebp - 018h]
xor edi, edi
cmp dword ptr [eax + 8], edi
jbe near ptr loc_7907e8
loc_790763:
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ebp + 8]
mov esi, edi
shl esi, 2
mov eax, dword ptr [esi + eax*1]
cmp ecx, dword ptr [eax]
jne short loc_7907db
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 02Ch]
cmp eax, dword ptr [ecx + 8]
jne short loc_7907db
mov ecx, dword ptr [ebp - 01Ch]
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
jne short loc_79079d
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [esi + eax*1]
mov ecx, dword ptr [ebp - 4]
cmp dword ptr [eax + 03Ch], ecx
jb short loc_7907db
loc_79079d:
cmp dword ptr [ebp + 010h], 0
mov ecx, dword ptr [ebp - 018h]
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [esi + eax*1]
mov edx, dword ptr [eax + 0Ch]
mov edx, dword ptr [ebp + edx*4 - 064h]
mov dword ptr [eax + 01Ch], ebx
je short loc_7907bf
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [esi + eax*1]
mov dword ptr [eax + 0Ch], edx
loc_7907bf:
mov eax, dword ptr [ecx + 014h]
mov esi, dword ptr [esi + eax*1]
mov eax, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 03Ch]
inc eax
cmp ecx, eax
jbe short loc_7907d2
mov eax, ecx
loc_7907d2:
lea ecx, [edx + ebx*4]
mov edx, dword ptr [ebp - 010h]
mov dword ptr [edx + ecx*4], eax
loc_7907db:
mov eax, dword ptr [ebp - 018h]
inc edi
cmp edi, dword ptr [eax + 8]
jb near ptr loc_790763
loc_7907e8:
inc dword ptr [ebp - 030h]
mov eax, dword ptr [ebp - 01Ch]
mov ecx, dword ptr [ebp - 030h]
cmp ecx, dword ptr [eax + 0Ch]
mov esi, dword ptr [ebp - 018h]
mov edi, eax
jb near ptr loc_790555
loc_7907ff:
cmp dword ptr [ebp + 010h], 0
jne short loc_79083d
mov eax, dword ptr [ebp + 0Ch]
and dword ptr [ebp - 038h], 0
test eax, eax
jbe short loc_790837
mov edx, dword ptr [ebp - 010h]
mov dword ptr [ebp - 040h], eax
loc_790816:
xor ecx, ecx
mov eax, edx
loc_79081a:
mov ebx, dword ptr [eax]
cmp ebx, dword ptr [ebp - 4]
ja short loc_79082c
inc ecx
add eax, 4
cmp ecx, 4
jb short loc_79081a
jmp short loc_79082f
loc_79082c:
inc dword ptr [ebp - 038h]
loc_79082f:
add edx, 010h
dec dword ptr [ebp - 040h]
jne short loc_790816
loc_790837:
mov eax, dword ptr [ebp - 038h]
mov dword ptr [edi + 02Ch], eax
loc_79083d:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_790455
xor edi, edi
jmp near ptr loc_79041c
loc_790853:
mov eax, dword ptr [ebp - 01Ch]
push offset aExpressionTooC
push 0FA4h
push dword ptr [eax + 034h]
push dword ptr [ebp - 018h]
call near ptr sub_7899a1
add esp, 010h
mov esi, 080004005h
jmp short loc_79088d
loc_790875:
mov ecx, dword ptr [esi + 04Ch]
mov dword ptr [eax], ecx
loc_79087a:
inc edx
cmp edx, dword ptr [esi + 8]
jb near ptr loc_790430
loc_790884:
xor esi, esi
jmp short loc_79088d
loc_790888:
mov esi, 08007000Eh
loc_79088d:
push dword ptr [ebp - 044h]
call near ptr _ZdlPv
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
push dword ptr [ebp - 8]
call near ptr _ZdlPv
add esp, 0Ch
pop edi
mov eax, esi
pop ebx
loc_7908ac:
pop esi
leave
ret 0Ch
.text ends
end
