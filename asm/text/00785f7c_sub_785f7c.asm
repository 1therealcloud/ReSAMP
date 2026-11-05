.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern unk_859060:byte
extern unk_859ef8:byte
extern unk_85a310:byte
extern unk_862d10:byte
public sub_785f7c
public loc_785fd6
public loc_786032
public loc_786059
public loc_78605e
public loc_78609c
public loc_7860a0
public loc_786103
public loc_78610f
public loc_786115
public loc_78611f
public loc_78612b
public loc_78612f
public loc_786140
public loc_78616c
public loc_78617c
public loc_786190
public loc_7861bc
public loc_7861cc
public loc_7861da
public loc_7861e2
public loc_7861ed
public loc_7861f6
public loc_786204
public loc_786210
public loc_786215
public loc_786218
public loc_78624d
public loc_78624f
public loc_78626a
public loc_786272
public loc_78627a
public loc_786298
public loc_786334
public loc_78633c
public loc_786344
public loc_786357
public loc_78636a
public loc_78637a
public loc_786388
public loc_786392
public loc_7863a9
public loc_7863c9
public loc_7863cc
public loc_7863e7
public loc_7863f5
public loc_78645a
public loc_7864d1
public loc_7864e0
public loc_7864e3
public loc_786504
public loc_78651a
public loc_786535
public loc_786547
public loc_786557
public loc_786561
public loc_786568
public loc_78657a
public loc_78658c
public loc_786592
public loc_7865a0
public loc_7865ab
public loc_7865c2
public loc_7865d4
public loc_7865db
public loc_7865ed
public loc_7865f5
public loc_7865ff
public loc_786615
public loc_786620
public loc_786634
public loc_78664a
public loc_786663
public loc_786675
public loc_786677
public loc_78667f
public loc_786695
public loc_78669c
public loc_78669f
public loc_7866e9
public loc_786731
public loc_786740
public loc_78674f
public loc_78677d
public loc_78678c
public loc_78679b
public loc_7867a2
public loc_7867b1
public loc_7867b5
public loc_7867bd
public loc_7867c4
public loc_7867d5
public loc_7867de
public loc_786833
public loc_786836
public loc_786850
public loc_786862
public loc_7868a6
public loc_7868ba
public loc_7868cd
public loc_7868d3
public loc_7868e5
public loc_7868e8
public loc_786924
public loc_786927
public loc_786939
public loc_786948
public loc_78694d
public loc_78695f
public loc_786987
public loc_7869a6
public loc_7869c5
public loc_7869d3
public loc_7869df
public loc_7869f9
public loc_7869fc
public loc_786a0e
public loc_786a14
public loc_786a34
public loc_786a6e
public loc_786a78
public loc_786aca
public loc_786b11
public loc_786b26
public loc_786b33
public loc_786b48
public loc_786b52
public loc_786b62
public loc_786b65
public loc_786b7f
public loc_786b8b
public loc_786bb6
public loc_786bed
public loc_786bf0
public loc_786c08
public loc_786c16
public loc_786c4c
public loc_786c5a
public loc_786c66
public loc_786c69
public loc_786c6c
public loc_786c6e
public loc_786c6f
.text segment byte public use32 'CODE'
sub_785f7c:
push ebp
mov ebp, esp
sub esp, 040h
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
mov edx, dword ptr [ebp + 014h]
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebp + 010h]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebx + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 01Ch]
push esi
mov esi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [eax + esi*4]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebp - 018h], ecx
mov ecx, dword ptr [esi]
mov dword ptr [ebp + 014h], edx
mov edx, dword ptr [ebx + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 1
mov dword ptr [ebp - 028h], ebx
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 014h], eax
jne short loc_785fd6
xor eax, eax
jmp near ptr loc_786c6f
loc_785fd6:
mov ecx, dword ptr [ebp - 018h]
mov esi, dword ptr [ecx + 018h]
mov edx, dword ptr [eax + 018h]
mov ecx, esi
and ecx, 01Fh
mov eax, edx
and eax, 01Fh
mov dword ptr [ebp - 0Ch], ecx
mov ecx, dword ptr [ebp - 4]
and edx, esi
push edi
mov edi, dword ptr [ecx + 018h]
mov dword ptr [ebp - 010h], eax
and edx, 020h
mov eax, edi
or edx, edi
and eax, 040h
test edx, 0E000000h
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ecx + 018h], edx
mov edi, 0FF000000h
jne short loc_78605e
mov esi, dword ptr [ebp - 8]
and esi, edi
cmp esi, 020000000h
je short loc_786032
cmp esi, 021000000h
je short loc_786032
cmp esi, 024000000h
jne short loc_78605e
loc_786032:
mov eax, dword ptr [ebp - 014h]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [ebp - 018h]
or esi, dword ptr [eax + 018h]
mov eax, 08000000h
db 085h,0F0h ; test eax, esi
jne short loc_786059
mov eax, 04000000h
db 085h,0F0h ; test eax, esi
jne short loc_786059
mov eax, 02000000h
db 085h,0F0h ; test eax, esi
je short loc_78605e
loc_786059:
or edx, eax
mov dword ptr [ecx + 018h], edx
loc_78605e:
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + 018h]
mov edx, dword ptr [ebp - 018h]
or eax, dword ptr [edx + 018h]
mov esi, 025000000h
test al, 040h
je short loc_7860a0
mov edx, dword ptr [ebp - 8]
and edx, edi
cmp edx, 020000000h
je short loc_78609c
cmp edx, 021000000h
je short loc_78609c
cmp edx, 024000000h
je short loc_78609c
cmp edx, esi
je short loc_78609c
cmp edx, 026000000h
jne short loc_7860a0
loc_78609c:
or dword ptr [ecx + 018h], 040h
loc_7860a0:
mov eax, dword ptr [ebp - 8]
and eax, edi
cmp eax, 020000000h
mov dword ptr [ebp - 8], eax
je near ptr loc_786204
cmp eax, 021000000h
je near ptr loc_7861f6
cmp eax, 022000000h
je near ptr loc_7861ed
cmp eax, 023000000h
je near ptr loc_7861ed
cmp eax, 024000000h
je near ptr loc_7861e2
cmp eax, esi
jne near ptr loc_786218
mov edx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 010h]
and eax, edx
and eax, 3
or dword ptr [ecx + 018h], eax
and edx, 4
mov esi, dword ptr [ecx + 018h]
je short loc_786103
test byte ptr [ebp - 010h], 4
jne short loc_78610f
loc_786103:
test byte ptr [ebp - 0Ch], 8
je short loc_786115
test byte ptr [ebp - 010h], 8
je short loc_786115
loc_78610f:
or esi, 4
mov dword ptr [ecx + 018h], esi
loc_786115:
test edx, edx
je short loc_78611f
test byte ptr [ebp - 010h], 8
jne short loc_78612b
loc_78611f:
test byte ptr [ebp - 0Ch], 8
je short loc_78612f
test byte ptr [ebp - 010h], 4
je short loc_78612f
loc_78612b:
or dword ptr [ecx + 018h], 8
loc_78612f:
mov eax, dword ptr [ebp - 018h]
cmp eax, dword ptr [ebp - 014h]
jne short loc_786140
or dword ptr [ecx + 018h], 4
jmp near ptr loc_786218
loc_786140:
mov esi, dword ptr [ebx + 010h]
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
test byte ptr [edx + 4], 2
je short loc_786190
mov eax, dword ptr [eax + 02Ch]
mov edx, dword ptr [ebx + 018h]
mov edx, dword ptr [edx + eax*4]
mov eax, dword ptr [edx]
and eax, edi
cmp eax, 011000000h
jne short loc_786190
xor eax, eax
cmp dword ptr [edx + 0Ch], eax
jbe short loc_78617c
mov esi, dword ptr [edx + 010h]
loc_78616c:
mov edi, dword ptr [ebp + 010h]
cmp dword ptr [esi], edi
je short loc_78617c
inc eax
add esi, 4
cmp eax, dword ptr [edx + 0Ch]
jb short loc_78616c
loc_78617c:
cmp eax, dword ptr [edx + 0Ch]
jae near ptr loc_786218
mov edx, dword ptr [edx + 8]
mov esi, dword ptr [ebp + 014h]
cmp dword ptr [edx + eax*4], esi
jmp short loc_7861da
loc_786190:
mov eax, dword ptr [ebp - 014h]
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
test byte ptr [edx + 4], 2
je short loc_786218
mov eax, dword ptr [eax + 02Ch]
mov edx, dword ptr [ebx + 018h]
mov edx, dword ptr [edx + eax*4]
mov eax, dword ptr [edx]
and eax, edi
cmp eax, 011000000h
jne short loc_786218
xor esi, esi
cmp esi, dword ptr [edx + 0Ch]
jae short loc_786218
mov eax, dword ptr [edx + 010h]
loc_7861bc:
mov edi, dword ptr [ebp + 014h]
cmp dword ptr [eax], edi
je short loc_7861cc
inc esi
add eax, 4
cmp esi, dword ptr [edx + 0Ch]
jb short loc_7861bc
loc_7861cc:
cmp esi, dword ptr [edx + 0Ch]
jae short loc_786218
mov eax, dword ptr [edx + 8]
mov edx, dword ptr [ebp + 010h]
cmp dword ptr [eax + esi*4], edx
loc_7861da:
jne short loc_786218
or dword ptr [ecx + 018h], 8
jmp short loc_786218
loc_7861e2:
mov eax, dword ptr [ebp - 010h]
and eax, dword ptr [ebp - 0Ch]
and eax, 0Eh
jmp short loc_786215
loc_7861ed:
or dword ptr [ecx + 018h], 02000017h
jmp short loc_786218
loc_7861f6:
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 0Ch]
or eax, 4
and edx, 4
jmp short loc_786210
loc_786204:
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 0Ch]
or eax, 8
and edx, 8
loc_786210:
and eax, dword ptr [ebp - 010h]
or eax, edx
loc_786215:
or dword ptr [ecx + 018h], eax
loc_786218:
cmp dword ptr [ebp - 01Ch], 0
jne short loc_786298
test byte ptr [ebp - 0Ch], 4
je short loc_78627a
test byte ptr [ebp - 010h], 8
je short loc_78627a
mov eax, dword ptr [ebp - 8]
cmp eax, 020000000h
je short loc_786272
cmp eax, 021000000h
je short loc_78626a
cmp eax, 022000000h
je near ptr loc_78679b
cmp eax, 023000000h
jne short loc_78627a
loc_78624d:
fld1
loc_78624f:
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push dword ptr [ebx + 050h]
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp - 4]
jmp near ptr loc_786c69
loc_78626a:
mov eax, dword ptr [ebp + 010h]
jmp near ptr loc_786c69
loc_786272:
mov eax, dword ptr [ebp + 014h]
jmp near ptr loc_786c69
loc_78627a:
test byte ptr [ebp - 0Ch], 8
je short loc_786298
test byte ptr [ebp - 010h], 4
je short loc_786298
cmp dword ptr [ebp - 8], 020000000h
je short loc_78626a
cmp dword ptr [ebp - 8], 021000000h
je short loc_786272
loc_786298:
mov eax, dword ptr [ebp - 018h]
mov esi, dword ptr [ebx + 010h]
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
mov edi, dword ptr [edx + 4]
mov edx, 080h
mov dword ptr [ebp - 024h], edi
and edi, edx
je near ptr loc_786392
cmp dword ptr [eax + 4], -1
jne near ptr loc_786392
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], dl
je near ptr loc_786392
mov eax, dword ptr [ebp - 014h]
cmp dword ptr [eax + 4], -1
jne near ptr loc_786392
mov ecx, dword ptr [ebp - 018h]
fld qword ptr [ecx + 010h]
fld qword ptr [eax + 010h]
mov eax, dword ptr [ebp - 8]
cmp eax, 020000000h
fstp qword ptr [ebp - 040h]
je near ptr loc_78637a
cmp eax, 021000000h
je short loc_78636a
cmp eax, 022000000h
je short loc_786357
cmp eax, 023000000h
je short loc_786344
cmp eax, 024000000h
je short loc_78633c
cmp eax, 025000000h
je short loc_786334
cmp eax, 026000000h
jne near ptr loc_786695
fld st(0)
fld qword ptr [ebp - 040h]
fpatan
fstp st(1)
jmp near ptr loc_78624f
loc_786334:
fmul qword ptr [ebp - 040h]
jmp near ptr loc_78624f
loc_78633c:
fadd qword ptr [ebp - 040h]
jmp near ptr loc_78624f
loc_786344:
fcomp qword ptr [ebp - 040h]
fnstsw ax
test ah, 1
je near ptr loc_78624d
jmp near ptr loc_78679b
loc_786357:
fcomp qword ptr [ebp - 040h]
fnstsw ax
test ah, 5
jp near ptr loc_78679b
jmp near ptr loc_78624d
loc_78636a:
fcom qword ptr [ebp - 040h]
fnstsw ax
test ah, 5
jp near ptr loc_78624f
jmp short loc_786388
loc_78637a:
fcom qword ptr [ebp - 040h]
fnstsw ax
test ah, 5
jnp near ptr loc_78624f
loc_786388:
fstp st(0)
fld qword ptr [ebp - 040h]
jmp near ptr loc_78624f
loc_786392:
cmp dword ptr [ebp - 01Ch], 0
jne near ptr loc_78669c
test edi, edi
je short loc_7863a9
mov eax, dword ptr [ebp - 018h]
cmp dword ptr [eax + 4], -1
je short loc_7863c9
loc_7863a9:
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 4], dl
mov eax, dword ptr [ebp - 014h]
je near ptr loc_78669f
cmp dword ptr [eax + 4], -1
jne near ptr loc_78669f
jmp short loc_7863cc
loc_7863c9:
mov eax, dword ptr [ebp - 014h]
loc_7863cc:
test edi, edi
je short loc_7863e7
mov edx, dword ptr [ebp - 018h]
cmp dword ptr [edx + 4], -1
jne short loc_7863e7
mov edi, dword ptr [ebp + 014h]
fld qword ptr [edx + 010h]
mov edx, dword ptr [ebp - 010h]
mov dword ptr [ebp + 8], edi
jmp short loc_7863f5
loc_7863e7:
fld qword ptr [eax + 010h]
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [ebp - 0Ch]
mov dword ptr [ebp + 8], eax
mov edi, eax
loc_7863f5:
mov eax, dword ptr [ebp - 8]
cmp eax, 020000000h
je near ptr loc_786663
cmp eax, 021000000h
je near ptr loc_786634
cmp eax, 022000000h
je near ptr loc_7865ab
cmp eax, 023000000h
je near ptr loc_78651a
cmp eax, 024000000h
je near ptr loc_786504
cmp eax, 025000000h
je short loc_78645a
cmp eax, 026000000h
jne near ptr loc_786695
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp near ptr loc_786c6c
cmp edi, dword ptr [ebp + 010h]
jmp near ptr loc_7867b5
loc_78645a:
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jnp near ptr loc_7865d4
fcom qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jnp near ptr loc_786675
fcomp qword ptr ds:[unk_859060]
fnstsw ax
test ah, 044h
jp near ptr loc_786c6c
mov edi, dword ptr [ebx + 014h]
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [edi + eax*4]
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
test byte ptr [edx + 4], 2
mov dword ptr [ebp - 018h], edi
je near ptr loc_786c6c
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 024000000h
jne near ptr loc_786c6c
mov ebx, dword ptr [eax + 0Ch]
xor edx, edx
test ebx, ebx
jbe short loc_7864e3
mov esi, dword ptr [eax + 010h]
loc_7864d1:
mov edi, dword ptr [ebp + 8]
cmp dword ptr [esi], edi
je short loc_7864e0
inc edx
add esi, 4
cmp edx, ebx
jb short loc_7864d1
loc_7864e0:
mov edi, dword ptr [ebp - 018h]
loc_7864e3:
cmp edx, ebx
jae near ptr loc_786c6c
mov eax, dword ptr [eax + 8]
mov esi, dword ptr [eax + edx*4]
add ebx, edx
cmp esi, dword ptr [eax + ebx*4]
jne near ptr loc_786c6c
mov eax, dword ptr [edi + esi*4]
jmp near ptr loc_786c66
loc_786504:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 044h
jp near ptr loc_786c6c
jmp near ptr loc_786677
loc_78651a:
cmp edi, dword ptr [ebp + 014h]
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
jne short loc_786557
test ah, 5
jp short loc_786535
test dl, 4
jne near ptr loc_7865d4
loc_786535:
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
jne short loc_786547
test dl, 8
jne short loc_786561
loc_786547:
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 1
jmp near ptr loc_786620
loc_786557:
test ah, 041h
jp short loc_786568
test dl, 4
je short loc_786568
loc_786561:
fstp st(0)
jmp near ptr loc_78624d
loc_786568:
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_78657a
test dl, 8
jne short loc_7865d4
loc_78657a:
fcom qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
jne short loc_78658c
test dl, 1
jne short loc_7865d4
loc_78658c:
fcomp qword ptr ds:[unk_85a310]
loc_786592:
fnstsw ax
test ah, 044h
jp near ptr loc_786c6c
test dl, 1
loc_7865a0:
je near ptr loc_786c6c
jmp near ptr loc_786677
loc_7865ab:
cmp edi, dword ptr [ebp + 014h]
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
jne short loc_7865f5
test ah, 5
jp short loc_7865c2
test dl, 4
jne short loc_786561
loc_7865c2:
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
jne short loc_7865db
test dl, 8
je short loc_7865db
loc_7865d4:
fstp st(0)
jmp near ptr loc_78679b
loc_7865db:
fcom qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 1
jne short loc_7865ed
test dl, 1
jne short loc_7865d4
loc_7865ed:
fcomp qword ptr ds:[unk_859ef8]
jmp short loc_786592
loc_7865f5:
test ah, 041h
jp short loc_7865ff
test dl, 4
jne short loc_7865d4
loc_7865ff:
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jne short loc_786615
test dl, 8
jne near ptr loc_786561
loc_786615:
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
loc_786620:
jne near ptr loc_786c6c
test dl, 1
je near ptr loc_786c6c
jmp near ptr loc_78624d
loc_786634:
fcom qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 1
jne short loc_78664a
test dl, 1
jne near ptr loc_78624f
loc_78664a:
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jp near ptr loc_786c6c
test dl, 4
jmp near ptr loc_7865a0
loc_786663:
fcom qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 1
jne short loc_78667f
test dl, 1
je short loc_78667f
loc_786675:
fstp st(0)
loc_786677:
mov dword ptr [ecx + 01Ch], edi
jmp near ptr loc_786c6c
loc_78667f:
fcom qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 041h
jp short loc_786695
test dl, 4
jne near ptr loc_78624f
loc_786695:
fstp st(0)
jmp near ptr loc_786c6c
loc_78669c:
mov eax, dword ptr [ebp - 014h]
loc_78669f:
cmp dword ptr [ebp - 018h], eax
jne short loc_7866e9
mov edx, dword ptr [ebp - 8]
cmp edx, 020000000h
je near ptr loc_78626a
cmp edx, 021000000h
je near ptr loc_78626a
cmp edx, 022000000h
je near ptr loc_7867b1
cmp edx, 023000000h
je near ptr loc_7867a2
cmp edx, 025000000h
jne short loc_7866e9
test byte ptr [ebp - 0Ch], 1
jne near ptr loc_78626a
loc_7866e9:
xor edi, edi
cmp dword ptr [ebp - 01Ch], edi
jne near ptr loc_786c6c
cmp dword ptr [ebp - 8], 024000000h
jne near ptr loc_78695f
mov ecx, dword ptr [eax]
mov ecx, dword ptr [esi + ecx*4]
test byte ptr [ecx + 4], 2
je short loc_78674f
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp ecx, 011000000h
jne short loc_78674f
mov edx, dword ptr [eax + 0Ch]
xor ecx, ecx
test edx, edx
jbe short loc_786740
mov esi, dword ptr [eax + 010h]
loc_786731:
mov edi, dword ptr [ebp + 014h]
cmp dword ptr [esi], edi
je short loc_786740
inc ecx
add esi, 4
cmp ecx, edx
jb short loc_786731
loc_786740:
cmp ecx, edx
jae short loc_78674f
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ebp + 010h]
cmp edx, dword ptr [eax + ecx*4]
je short loc_78679b
loc_78674f:
test byte ptr [ebp - 024h], 2
je short loc_7867bd
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp ecx, 011000000h
jne short loc_7867bd
mov edx, dword ptr [eax + 0Ch]
xor ecx, ecx
test edx, edx
jbe short loc_78678c
mov esi, dword ptr [eax + 010h]
loc_78677d:
mov edi, dword ptr [esi]
cmp edi, dword ptr [ebp + 010h]
je short loc_78678c
inc ecx
add esi, 4
cmp ecx, edx
jb short loc_78677d
loc_78678c:
cmp ecx, edx
jae short loc_7867bd
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [ebp + 014h]
cmp edx, dword ptr [eax + ecx*4]
jne short loc_7867bd
loc_78679b:
fldz
jmp near ptr loc_78624f
loc_7867a2:
cmp dword ptr [ebp - 01Ch], 0
jne near ptr loc_786c6c
jmp near ptr loc_78624d
loc_7867b1:
cmp dword ptr [ebp - 01Ch], 0
loc_7867b5:
jne near ptr loc_786c6c
jmp short loc_78679b
loc_7867bd:
and dword ptr [ebp - 018h], 0
mov esi, dword ptr [ebp - 024h]
loc_7867c4:
test byte ptr [ebp - 018h], 4
je short loc_7867d5
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp + 014h]
jmp short loc_7867de
loc_7867d5:
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp + 010h]
loc_7867de:
mov dword ptr [ebp - 0Ch], eax
mov eax, dword ptr [ebp - 018h]
and eax, 2
mov dword ptr [ebp - 034h], eax
je short loc_786862
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [edx + eax*4]
mov edi, dword ptr [eax]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + edi*4]
test byte ptr [ecx + 4], 2
je near ptr loc_78694d
mov ecx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp ecx, 011000000h
jne near ptr loc_78694d
and dword ptr [ebp - 014h], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_786862
mov ecx, dword ptr [eax + 010h]
jmp short loc_786836
loc_786833:
mov ecx, dword ptr [ebp - 02Ch]
loc_786836:
mov edi, dword ptr [ebp - 01Ch]
cmp edi, dword ptr [ecx]
je short loc_786850
inc dword ptr [ebp - 014h]
add ecx, 4
mov dword ptr [ebp - 02Ch], ecx
mov ecx, dword ptr [ebp - 014h]
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_786833
jmp short loc_786862
loc_786850:
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + ecx*4]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 01Ch]
mov dword ptr [ebp - 01Ch], eax
loc_786862:
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov edx, dword ptr [edx + edi*4]
test byte ptr [edx + 4], 2
je near ptr loc_78694d
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 024000000h
jne near ptr loc_78694d
mov edi, dword ptr [eax + 0Ch]
xor edx, edx
test edi, edi
jbe short loc_7868e8
mov esi, dword ptr [eax + 010h]
loc_7868a6:
mov ebx, dword ptr [ebp - 0Ch]
cmp ebx, dword ptr [esi]
je short loc_7868ba
inc edx
add esi, 4
cmp edx, edi
jb short loc_7868a6
mov esi, dword ptr [ebp - 024h]
jmp short loc_7868e5
loc_7868ba:
mov eax, dword ptr [eax + 8]
add edi, edx
test byte ptr [ebp - 018h], 1
je short loc_7868cd
mov esi, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + edi*4]
jmp short loc_7868d3
loc_7868cd:
mov esi, dword ptr [eax + edi*4]
mov eax, dword ptr [eax + edx*4]
loc_7868d3:
mov edx, dword ptr [ecx + esi*4]
mov eax, dword ptr [ecx + eax*4]
mov esi, dword ptr [edx + 01Ch]
mov eax, dword ptr [eax + 01Ch]
mov dword ptr [ebp - 024h], esi
mov dword ptr [ebp - 03Ch], eax
loc_7868e5:
mov ebx, dword ptr [ebp - 028h]
loc_7868e8:
cmp dword ptr [ebp - 034h], 0
jne short loc_786948
mov eax, dword ptr [ecx + esi*4]
mov edi, dword ptr [eax]
mov edx, dword ptr [ebx + 010h]
mov edx, dword ptr [edx + edi*4]
test byte ptr [edx + 4], 2
je short loc_78694d
mov edx, dword ptr [eax + 02Ch]
mov eax, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 011000000h
jne short loc_78694d
xor edx, edx
cmp dword ptr [eax + 0Ch], edx
jbe short loc_786948
mov edi, dword ptr [eax + 010h]
jmp short loc_786927
loc_786924:
mov edi, dword ptr [ebp - 034h]
loc_786927:
cmp esi, dword ptr [edi]
je short loc_786939
inc edx
add edi, 4
cmp edx, dword ptr [eax + 0Ch]
mov dword ptr [ebp - 034h], edi
jb short loc_786924
jmp short loc_786948
loc_786939:
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + edx*4]
mov eax, dword ptr [ecx + eax*4]
mov esi, dword ptr [eax + 01Ch]
mov dword ptr [ebp - 024h], esi
loc_786948:
cmp dword ptr [ebp - 01Ch], esi
je short loc_7869c5
loc_78694d:
inc dword ptr [ebp - 018h]
cmp dword ptr [ebp - 018h], 8
jb near ptr loc_7867c4
mov ecx, dword ptr [ebp - 4]
xor edi, edi
loc_78695f:
cmp dword ptr [ebp - 8], 025000000h
jne near ptr loc_786a78
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 038h], eax
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebp - 034h], eax
mov dword ptr [ebp - 01Ch], edi
mov dword ptr [ebp - 020h], edi
mov dword ptr [ebp - 02Ch], edi
mov dword ptr [ebp - 030h], edi
mov dword ptr [ebp - 024h], edi
loc_786987:
mov edx, dword ptr [ebp + edi*1 - 038h]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov edi, dword ptr [eax]
mov esi, dword ptr [ebx + 010h]
mov esi, dword ptr [esi + edi*4]
test byte ptr [esi + 4], 2
mov edi, dword ptr [ebp - 024h]
je near ptr loc_786a34
loc_7869a6:
mov esi, dword ptr [eax + 02Ch]
mov eax, dword ptr [ebx + 018h]
mov eax, dword ptr [eax + esi*4]
mov esi, dword ptr [eax]
and esi, 0FF000000h
cmp esi, 011000000h
jne short loc_7869d3
lea esi, [ebp + edi*1 - 020h]
jmp short loc_7869df
loc_7869c5:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 03Ch]
mov dword ptr [eax + 01Ch], ecx
jmp near ptr loc_786c6c
loc_7869d3:
cmp esi, 012000000h
jne short loc_786a34
lea esi, [ebp + edi*1 - 030h]
loc_7869df:
xor ecx, ecx
cmp dword ptr [esi], ecx
sete cl
mov dword ptr [esi], ecx
mov esi, dword ptr [eax + 0Ch]
xor ecx, ecx
test esi, esi
mov dword ptr [ebp - 028h], esi
jbe short loc_786a14
mov esi, dword ptr [eax + 010h]
jmp short loc_7869fc
loc_7869f9:
mov esi, dword ptr [ebp - 03Ch]
loc_7869fc:
cmp dword ptr [esi], edx
je short loc_786a0e
inc ecx
add esi, 4
cmp ecx, dword ptr [ebp - 028h]
mov dword ptr [ebp - 03Ch], esi
jb short loc_7869f9
jmp short loc_786a14
loc_786a0e:
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [eax + ecx*4]
loc_786a14:
cmp ecx, dword ptr [ebp - 028h]
jae short loc_786a6e
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov esi, dword ptr [eax]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + esi*4]
test byte ptr [ecx + 4], 2
mov ecx, dword ptr [ebp - 4]
jne near ptr loc_7869a6
loc_786a34:
mov dword ptr [ebp + edi*1 - 038h], edx
add edi, 4
cmp edi, 8
mov dword ptr [ebp - 024h], edi
jb near ptr loc_786987
mov eax, dword ptr [ebp - 038h]
cmp eax, dword ptr [ebp - 034h]
jne short loc_786a78
mov eax, dword ptr [ebp - 030h]
cmp eax, dword ptr [ebp - 02Ch]
je short loc_786a78
mov eax, dword ptr [ebp - 020h]
cmp eax, dword ptr [ebp - 01Ch]
je near ptr loc_78624d
fld qword ptr ds:[unk_862d10]
jmp near ptr loc_78624f
loc_786a6e:
mov eax, 080004005h
jmp near ptr loc_786c6e
loc_786a78:
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [edx + eax*4]
mov edi, dword ptr [esi]
mov eax, dword ptr [ebx + 010h]
mov edi, dword ptr [eax + edi*4]
test byte ptr [edi + 4], 2
mov dword ptr [ebp - 018h], edx
je near ptr loc_786c6c
mov edi, dword ptr [ebp + 014h]
mov edi, dword ptr [edx + edi*4]
mov edx, dword ptr [edi]
mov eax, dword ptr [eax + edx*4]
test byte ptr [eax + 4], 2
je near ptr loc_786c6c
cmp dword ptr [ebp - 8], 025000000h
je short loc_786aca
cmp dword ptr [ebp - 8], 022000000h
je short loc_786aca
cmp dword ptr [ebp - 8], 023000000h
jne near ptr loc_786bb6
loc_786aca:
mov eax, dword ptr [ebx + 018h]
mov edi, dword ptr [edi + 02Ch]
mov edx, dword ptr [esi + 02Ch]
mov edx, dword ptr [eax + edx*4]
mov eax, dword ptr [eax + edi*4]
mov edi, dword ptr [edx]
and edi, 0FF000000h
cmp edi, 011000000h
jne near ptr loc_786bb6
mov edi, dword ptr [eax]
and edi, 0FF000000h
cmp edi, 011000000h
jne near ptr loc_786bb6
mov ecx, dword ptr [ebp + 8]
and dword ptr [ebp - 01Ch], 0
cmp dword ptr [ecx + 0Ch], 0
jbe short loc_786b26
mov edi, dword ptr [ecx + 010h]
loc_786b11:
mov esi, dword ptr [ebp + 0Ch]
cmp esi, dword ptr [edi]
je short loc_786b26
mov esi, dword ptr [ecx + 0Ch]
inc dword ptr [ebp - 01Ch]
add edi, 4
cmp dword ptr [ebp - 01Ch], esi
jb short loc_786b11
loc_786b26:
and dword ptr [ebp + 0Ch], 0
cmp dword ptr [edx + 0Ch], 0
jbe short loc_786b48
mov edi, dword ptr [edx + 010h]
loc_786b33:
mov esi, dword ptr [ebp + 010h]
cmp esi, dword ptr [edi]
je short loc_786b48
inc dword ptr [ebp + 0Ch]
mov esi, dword ptr [edx + 0Ch]
add edi, 4
cmp dword ptr [ebp + 0Ch], esi
jb short loc_786b33
loc_786b48:
xor edi, edi
cmp dword ptr [eax + 0Ch], edi
jbe short loc_786b65
mov ecx, dword ptr [eax + 010h]
loc_786b52:
mov esi, dword ptr [ebp + 014h]
cmp esi, dword ptr [ecx]
je short loc_786b62
inc edi
add ecx, 4
cmp edi, dword ptr [eax + 0Ch]
jb short loc_786b52
loc_786b62:
mov ecx, dword ptr [ebp + 8]
loc_786b65:
cmp dword ptr [ebp - 8], 025000000h
mov eax, dword ptr [eax + 8]
jne short loc_786b7f
mov edx, dword ptr [edx + 8]
mov esi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [edx + esi*4]
mov eax, dword ptr [eax + edi*4]
jmp short loc_786b8b
loc_786b7f:
mov esi, dword ptr [eax + edi*4]
mov eax, dword ptr [edx + 8]
mov edx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + edx*4]
loc_786b8b:
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [edx + esi*4]
mov esi, dword ptr [ecx + 8]
mov edi, dword ptr [edx + 01Ch]
mov edx, dword ptr [ebp - 01Ch]
mov dword ptr [esi + edx*4], edi
mov esi, dword ptr [ebx + 014h]
mov eax, dword ptr [esi + eax*4]
mov esi, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [eax + 01Ch]
add esi, edx
mov dword ptr [ecx + esi*4], eax
jmp near ptr loc_786c6c
loc_786bb6:
cmp dword ptr [ebp - 8], 022000000h
jne short loc_786c16
test byte ptr [ebp - 010h], 1
je short loc_786c16
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 011000000h
jne short loc_786c16
and dword ptr [ebp + 8], 0
cmp dword ptr [eax + 0Ch], 0
jbe short loc_786c08
mov edx, dword ptr [eax + 010h]
jmp short loc_786bf0
loc_786bed:
mov edx, dword ptr [ebp + 0Ch]
loc_786bf0:
mov edi, dword ptr [ebp + 010h]
cmp dword ptr [edx], edi
je short loc_786c08
inc dword ptr [ebp + 8]
add edx, 4
mov dword ptr [ebp + 0Ch], edx
mov edx, dword ptr [ebp + 8]
cmp edx, dword ptr [eax + 0Ch]
jb short loc_786bed
loc_786c08:
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [ebp + 014h]
mov edi, dword ptr [ebp + 8]
cmp dword ptr [edx + edi*4], eax
je short loc_786c69
loc_786c16:
cmp dword ptr [ebp - 8], 025000000h
jne short loc_786c6c
mov edi, dword ptr [ebp + 010h]
cmp edi, dword ptr [ebp + 014h]
jne short loc_786c6c
mov edx, dword ptr [ebx + 018h]
mov eax, dword ptr [esi + 02Ch]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [eax]
and edx, 0FF000000h
cmp edx, 016000000h
jne short loc_786c6c
mov ebx, dword ptr [eax + 0Ch]
xor edx, edx
test ebx, ebx
jbe short loc_786c6c
mov esi, dword ptr [eax + 010h]
loc_786c4c:
cmp dword ptr [esi], edi
je short loc_786c5a
inc edx
add esi, 4
cmp edx, ebx
jb short loc_786c4c
jmp short loc_786c6c
loc_786c5a:
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [ebp - 018h]
mov eax, dword ptr [edx + eax*4]
loc_786c66:
mov eax, dword ptr [eax + 01Ch]
loc_786c69:
mov dword ptr [ecx + 01Ch], eax
loc_786c6c:
xor eax, eax
loc_786c6e:
pop edi
loc_786c6f:
pop esi
pop ebx
leave
ret 010h
.text ends
end
