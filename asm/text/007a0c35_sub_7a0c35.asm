.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern aC_3:byte
extern aExceededMaximumCo:byte
extern aLiteralValuesOuts:byte
extern aProgramTooComplex:byte
extern fMinusOne:byte
extern sub_7899a1:near
extern sub_789a10:near
extern unk_85a310:byte
public sub_7a0c35
public loc_7a0c91
public loc_7a0cc6
public loc_7a0cd4
public loc_7a0cef
public loc_7a0d02
public loc_7a0d0c
public loc_7a0d1a
public loc_7a0d87
public loc_7a0d94
public loc_7a0da0
public loc_7a0da3
public loc_7a0dd5
public loc_7a0dd9
public loc_7a0dff
public loc_7a0e4c
public loc_7a0e61
public loc_7a0e87
public loc_7a0ea3
public loc_7a0ed0
public loc_7a0ed9
public loc_7a0ee2
public loc_7a0eef
public loc_7a0f19
public loc_7a0f28
public loc_7a0f37
public loc_7a0f45
public loc_7a0f85
public loc_7a0f8c
public loc_7a0fae
public loc_7a0fbb
public loc_7a0fe2
public loc_7a0fee
public loc_7a1010
public loc_7a1021
public loc_7a1066
public loc_7a1074
public loc_7a108c
public loc_7a10a7
public loc_7a10ae
public loc_7a10c7
public loc_7a10cd
public loc_7a10cf
public loc_7a10d7
public loc_7a10dc
.text segment byte public use32 'CODE'
sub_7a0c35:
push ebp
lea ebp, [esp - 078h]
sub esp, 016Ch
push ebx
push esi
push edi
push 020h
mov esi, ecx
mov ebx, dword ptr [esi + 8]
pop ecx
push 020h
xor eax, eax
lea edi, [ebp - 0F4h]
rep stosd
pop ecx
push 8
lea edi, [ebp - 074h]
rep stosd
pop ecx
push 4
push 8
lea edi, [ebp + 0Ch]
push 0189h
rep stosd
push offset aC_3
mov ecx, esi
mov dword ptr [ebp + 05Ch], ebx
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
and dword ptr [ebp + 064h], 0
xor edx, edx
inc edx
test ebx, ebx
mov dword ptr [ebp + 050h], eax
jbe short loc_7a0cd4
mov ebx, dword ptr [esi + 010h]
mov edi, dword ptr [esi + 014h]
loc_7a0c91:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ebx + ecx*4]
mov ecx, dword ptr [ecx + 4]
test ch, 1
je short loc_7a0cc6
test cl, 0C0h
jne short loc_7a0cc6
mov ecx, dword ptr [eax + 8]
cmp ecx, dword ptr [esi + 078h]
ja short loc_7a0d02
mov eax, ecx
shl eax, 4
mov dword ptr [ebp + eax*1 - 074h], edx
mov dword ptr [ebp + eax*1 - 070h], edx
mov dword ptr [ebp + eax*1 - 06Ch], edx
mov dword ptr [ebp + eax*1 - 068h], edx
mov dword ptr [ebp + ecx*4 + 0Ch], edx
loc_7a0cc6:
inc dword ptr [ebp + 064h]
mov eax, dword ptr [ebp + 064h]
add edi, 4
cmp eax, dword ptr [ebp + 05Ch]
jb short loc_7a0c91
loc_7a0cd4:
mov ecx, dword ptr [esi + 0138h]
mov eax, dword ptr [esi + 0134h]
and dword ptr [ebp + 070h], 0
lea edx, [eax + ecx*1]
test edx, edx
jbe near ptr loc_7a10a7
loc_7a0cef:
cmp dword ptr [ebp + 070h], eax
jae short loc_7a0d0c
mov edx, dword ptr [esi + 0140h]
mov edi, dword ptr [ebp + 070h]
mov ebx, dword ptr [edx + edi*4]
jmp short loc_7a0d1a
loc_7a0d02:
push offset aExceededMaximumCo
jmp near ptr loc_7a10dc
loc_7a0d0c:
mov edx, dword ptr [ebp + 070h]
mov edi, dword ptr [esi + 0144h]
sub edx, eax
mov ebx, dword ptr [edi + edx*4]
loc_7a0d1a:
and dword ptr [ebp + 068h], 0
test ebx, ebx
mov dword ptr [ebp + 058h], ebx
je near ptr loc_7a108c
cmp dword ptr [ebx + 0Ch], 0
je near ptr loc_7a108c
mov edx, dword ptr [ebx + 010h]
mov edi, dword ptr [edx]
cmp edi, -1
je near ptr loc_7a108c
mov edx, dword ptr [ebx]
test edx, 0FF000000h
mov dword ptr [ebp + 054h], edx
je near ptr loc_7a108c
mov edx, dword ptr [esi + 014h]
mov edx, dword ptr [edx + edi*4]
cmp dword ptr [edx + 0Ch], 3
je short loc_7a0dd9
cmp dword ptr [ebx + 0Ch], 4
je short loc_7a0dd9
cmp dword ptr [ebp + 070h], eax
jb short loc_7a0dd9
mov edi, dword ptr [ebp + 070h]
xor edx, edx
sub edi, eax
inc edx
inc edi
cmp edi, ecx
jae short loc_7a0da3
mov ecx, dword ptr [ebp + 070h]
mov ebx, dword ptr [esi + 0144h]
mov edi, ecx
sub edi, eax
sub ecx, eax
inc edi
inc ecx
loc_7a0d87:
mov edi, dword ptr [ebx + edi*4]
test edi, edi
je short loc_7a0d94
test byte ptr [edi + 3], 0FFh
jne short loc_7a0da0
loc_7a0d94:
inc edx
inc ecx
cmp ecx, dword ptr [esi + 0138h]
mov edi, ecx
jb short loc_7a0d87
loc_7a0da0:
mov ebx, dword ptr [ebp + 058h]
loc_7a0da3:
sub edx, eax
mov eax, dword ptr [ebp + 070h]
add edx, eax
cmp edx, dword ptr [esi + 0138h]
jae short loc_7a0dd9
mov eax, dword ptr [esi + 0144h]
mov eax, dword ptr [eax + edx*4]
cmp dword ptr [eax + 0Ch], 1
mov dword ptr [ebp + 068h], eax
jne short loc_7a0dd5
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 0Ch], 3
je short loc_7a0dd9
loc_7a0dd5:
and dword ptr [ebp + 068h], 0
loc_7a0dd9:
mov eax, dword ptr [ebp + 054h]
and eax, 0FFFFFFh
mov dword ptr [ebp + 060h], eax
mov eax, dword ptr [ebx + 4]
xor edx, edx
div dword ptr [ebp + 060h]
and dword ptr [ebp + 054h], 0
test eax, eax
mov dword ptr [ebp + 04Ch], eax
jbe near ptr loc_7a108c
and dword ptr [ebp + 064h], 0
loc_7a0dff:
mov ecx, dword ptr [ebp + 064h]
xor eax, eax
lea edi, [ebp + 03Ch]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebx + 8]
mov edi, dword ptr [esi + 010h]
lea edx, [ecx + eax*1]
mov eax, dword ptr [edx]
mov ecx, dword ptr [esi + 014h]
mov ebx, dword ptr [ecx + eax*4]
mov ebx, dword ptr [ebx]
mov edi, dword ptr [edi + ebx*4]
test byte ptr [edi + 4], 080h
mov ebx, dword ptr [ebp + 058h]
je near ptr loc_7a1074
cmp eax, dword ptr [ebp + 05Ch]
jae near ptr loc_7a1074
xor eax, eax
cmp dword ptr [ebp + 060h], eax
mov dword ptr [ebp + 06Ch], eax
jbe short loc_7a0e87
mov edi, dword ptr [ebx]
and edi, 0FF000000h
mov dword ptr [ebp + 074h], edi
loc_7a0e4c:
cmp dword ptr [ebp + 074h], 030000000h
je short loc_7a0e61
mov edi, dword ptr [ebx + 010h]
mov eax, dword ptr [edi + eax*4]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 0Ch]
loc_7a0e61:
mov edi, dword ptr [edx]
mov edi, dword ptr [ecx + edi*4]
fld qword ptr [edi + 010h]
shl eax, 2
fstp dword ptr [ebp + eax*1 + 02Ch]
mov dword ptr [ebp + eax*1 + 03Ch], 1
mov eax, dword ptr [ebp + 06Ch]
inc eax
add edx, 4
cmp eax, dword ptr [ebp + 060h]
mov dword ptr [ebp + 06Ch], eax
jb short loc_7a0e4c
loc_7a0e87:
cmp dword ptr [ebp + 068h], 0
je short loc_7a0ed9
mov eax, dword ptr [ebp + 068h]
mov eax, dword ptr [eax + 4]
test eax, eax
jbe short loc_7a0ed9
mov edx, dword ptr [ebp + 068h]
mov edx, dword ptr [edx + 8]
mov dword ptr [ebp + 074h], edx
mov dword ptr [ebp + 06Ch], eax
loc_7a0ea3:
mov eax, dword ptr [ebp + 074h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + edi*4]
test byte ptr [edx + 4], 080h
je short loc_7a0ed0
mov edx, dword ptr [ebp + 074h]
mov edx, dword ptr [edx]
cmp edx, dword ptr [ebp + 05Ch]
jae short loc_7a0ed0
fld qword ptr [eax + 010h]
mov dword ptr [ebp + 048h], 1
fstp dword ptr [ebp + 038h]
loc_7a0ed0:
add dword ptr [ebp + 074h], 4
dec dword ptr [ebp + 06Ch]
jne short loc_7a0ea3
loc_7a0ed9:
xor edi, edi
xor ecx, ecx
mov dword ptr [ebp + 06Ch], edi
xor edx, edx
loc_7a0ee2:
cmp dword ptr [ebp + edi*4 + 0Ch], ecx
jne short loc_7a0f28
mov dword ptr [ebp + 074h], 1
loc_7a0eef:
cmp dword ptr [ebp + ecx*1 + 03Ch], 0
je short loc_7a0f19
fld dword ptr [ebp + ecx*1 + 02Ch]
lea eax, [edx + ecx*1]
fcomp dword ptr [ebp + eax*1 - 0F4h]
fnstsw ax
test ah, 044h
jnp short loc_7a0f19
lea eax, [edx + ecx*1]
cmp dword ptr [ebp + eax*1 - 074h], 0
je short loc_7a0f19
and dword ptr [ebp + 074h], 0
loc_7a0f19:
add ecx, 4
cmp ecx, 010h
jb short loc_7a0eef
xor ecx, ecx
cmp dword ptr [ebp + 074h], ecx
jne short loc_7a0f37
loc_7a0f28:
inc edi
add edx, 010h
cmp edx, 080h
mov dword ptr [ebp + 06Ch], edi
jb short loc_7a0ee2
loc_7a0f37:
cmp edi, 8
je near ptr loc_7a10d7
mov dword ptr [ebp + 074h], ecx
xor edx, edx
loc_7a0f45:
cmp dword ptr [ebp + edx*4 + 03Ch], 0
je short loc_7a0f8c
lea ecx, [ebp + edx*4 + 02Ch]
fld dword ptr [ecx]
lea eax, [edx + edi*4]
shl eax, 2
fstp dword ptr [ebp + eax*1 - 0F4h]
mov dword ptr [ebp + eax*1 - 074h], 1
fld dword ptr [ecx]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 041h
je short loc_7a0f85
fld dword ptr [ecx]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_7a0f8c
loc_7a0f85:
mov dword ptr [ebp + 074h], 1
loc_7a0f8c:
inc edx
cmp edx, 4
jb short loc_7a0f45
cmp dword ptr [ebp + 074h], 0
je short loc_7a0fae
push offset aLiteralValuesOuts
push 01260h
push dword ptr [ebx + 034h]
push esi
call near ptr sub_789a10
add esp, 010h
loc_7a0fae:
xor edi, edi
cmp dword ptr [ebp + 060h], edi
jbe short loc_7a1010
mov ecx, dword ptr [ebp + 064h]
mov dword ptr [ebp + 074h], ecx
loc_7a0fbb:
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [ecx + edx*1]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx]
fld qword ptr [ecx + 010h]
push ecx
and edx, 0FF000000h
cmp edx, 030000000h
push ecx
fstp qword ptr [esp]
jne short loc_7a0fe2
push edi
jmp short loc_7a0fee
loc_7a0fe2:
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx + edi*4]
mov eax, dword ptr [eax + ecx*4]
push dword ptr [eax + 0Ch]
loc_7a0fee:
push dword ptr [ebp + 06Ch]
mov ecx, esi
push dword ptr [ebp + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp + 074h]
mov edx, dword ptr [ebx + 8]
mov dword ptr [ecx + edx*1], eax
inc edi
add ecx, 4
cmp edi, dword ptr [ebp + 060h]
mov dword ptr [ebp + 074h], ecx
jb short loc_7a0fbb
loc_7a1010:
mov eax, dword ptr [ebp + 068h]
test eax, eax
je short loc_7a1074
and dword ptr [ebp + 074h], 0
cmp dword ptr [eax + 4], 0
jbe short loc_7a1074
loc_7a1021:
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 074h]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 080h
je short loc_7a1066
cmp ecx, dword ptr [ebp + 05Ch]
jae short loc_7a1066
fld qword ptr [eax + 010h]
push ecx
push ecx
fstp qword ptr [esp]
push 3
push dword ptr [ebp + 06Ch]
mov ecx, esi
push dword ptr [ebp + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [ebp + 068h]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ebp + 074h]
mov dword ptr [ecx + edx*4], eax
loc_7a1066:
inc dword ptr [ebp + 074h]
mov eax, dword ptr [ebp + 068h]
mov ecx, dword ptr [ebp + 074h]
cmp ecx, dword ptr [eax + 4]
jb short loc_7a1021
loc_7a1074:
mov eax, dword ptr [ebp + 060h]
inc dword ptr [ebp + 054h]
shl eax, 2
add dword ptr [ebp + 064h], eax
mov eax, dword ptr [ebp + 054h]
cmp eax, dword ptr [ebp + 04Ch]
jb near ptr loc_7a0dff
loc_7a108c:
mov ecx, dword ptr [esi + 0138h]
mov eax, dword ptr [esi + 0134h]
inc dword ptr [ebp + 070h]
lea edx, [eax + ecx*1]
cmp dword ptr [ebp + 070h], edx
jb near ptr loc_7a0cef
loc_7a10a7:
xor ecx, ecx
cmp dword ptr [ebp + 05Ch], ecx
jbe short loc_7a10cd
loc_7a10ae:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax]
mov edi, dword ptr [esi + 010h]
mov edx, dword ptr [edi + edx*4]
test byte ptr [edx + 4], 080h
je short loc_7a10c7
mov edx, dword ptr [esi + 04Ch]
mov dword ptr [eax], edx
loc_7a10c7:
inc ecx
cmp ecx, dword ptr [ebp + 05Ch]
jb short loc_7a10ae
loc_7a10cd:
xor eax, eax
loc_7a10cf:
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
loc_7a10d7:
push offset aProgramTooComplex
loc_7a10dc:
push 0119Bh
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a10cf
.text ends
end
