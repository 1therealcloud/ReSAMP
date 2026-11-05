.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aInternalErro_7:byte
extern aRedefinitionOf:byte
extern aRedefinition_0:byte
extern aStmts:byte
extern sub_781f36:near
extern sub_781f55:near
extern sub_7921dc:near
extern sub_79227b:near
public sub_7923e2
public loc_79240f
public loc_79241f
public loc_792437
public loc_792443
public loc_792468
public loc_79246c
public loc_792471
public loc_792478
public loc_79247b
public loc_7924a1
public loc_7924c8
public loc_7924e3
public loc_7924f4
public loc_792506
public loc_792509
public loc_792515
public loc_792533
public loc_792537
public loc_79253c
public loc_792552
public loc_792563
public loc_792565
public loc_792569
public loc_792570
public loc_79258a
public loc_7925c0
public loc_7925c2
public loc_7925c4
.text segment byte public use32 'CODE'
sub_7923e2:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
mov dword ptr [ebp - 0Ch], ebx
jne short loc_79240f
push offset aInternalErro_7
push eax
push eax
push ebx
call near ptr sub_79227b
add esp, 010h
mov eax, 080004005h
jmp near ptr loc_7925c4
loc_79240f:
mov ecx, dword ptr [ebp + 8]
push esi
push edi
mov edi, dword ptr [ecx + 014h]
add edi, 010h
add eax, 018h
jmp short loc_79247b
loc_79241f:
mov ecx, dword ptr [esi + 8]
cmp dword ptr [ecx + 02Ch], 0
jne short loc_792478
mov edx, dword ptr [ebp + 8]
cmp dword ptr [edx + 010h], 2
jne short loc_792437
cmp dword ptr [ecx + 010h], 2
je short loc_792478
loc_792437:
mov ecx, dword ptr [ecx + 014h]
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [edi + 8]
loc_792443:
mov dl, byte ptr [ecx]
mov ebx, dword ptr [ebp - 8]
mov byte ptr [ebp - 1], dl
cmp dl, byte ptr [ebx]
jne short loc_79246c
test dl, dl
je short loc_792468
mov dl, byte ptr [ecx + 1]
mov byte ptr [ebp - 1], dl
cmp dl, byte ptr [ebx + 1]
jne short loc_79246c
add dword ptr [ebp - 8], 2
inc ecx
inc ecx
test dl, dl
jne short loc_792443
loc_792468:
xor ecx, ecx
jmp short loc_792471
loc_79246c:
sbb ecx, ecx
sbb ecx, -1
loc_792471:
test ecx, ecx
je short loc_7924c8
mov ebx, dword ptr [ebp - 0Ch]
loc_792478:
lea eax, [esi + 0Ch]
loc_79247b:
mov esi, dword ptr [eax]
test esi, esi
jne short loc_79241f
mov eax, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
je short loc_7924a1
cmp dword ptr [eax + 010h], 3
jne short loc_7924a1
cmp dword ptr [ecx + 010h], 2
jne short loc_7924a1
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
mov dword ptr [ebp + 0Ch], ecx
jne short loc_792509
loc_7924a1:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je near ptr loc_792563
push offset aStmts
push 0
push 0
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
mov esi, eax
jmp near ptr loc_792565
loc_7924c8:
cmp dword ptr [ebp + 0Ch], 0
je short loc_7924e3
mov eax, dword ptr [eax]
push dword ptr [eax + 8]
push dword ptr [ebp + 8]
call near ptr sub_781f36
test eax, eax
jne near ptr loc_7925c0
loc_7924e3:
push dword ptr [edi + 8]
push offset aRedefinitionOf
push 0BBBh
push edi
push dword ptr [ebp - 0Ch]
loc_7924f4:
call near ptr sub_7921dc
add esp, 014h
mov eax, 080004005h
jmp near ptr loc_7925c2
loc_792506:
mov ecx, dword ptr [ebp + 0Ch]
loc_792509:
mov eax, dword ptr [ecx + 8]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
mov esi, dword ptr [edi + 8]
loc_792515:
mov dl, byte ptr [esi]
mov cl, dl
cmp dl, byte ptr [eax]
jne short loc_792537
test cl, cl
je short loc_792533
mov dl, byte ptr [esi + 1]
mov cl, dl
cmp dl, byte ptr [eax + 1]
jne short loc_792537
inc esi
inc esi
inc eax
inc eax
test cl, cl
jne short loc_792515
loc_792533:
xor eax, eax
jmp short loc_79253c
loc_792537:
sbb eax, eax
sbb eax, -1
loc_79253c:
test eax, eax
je short loc_792552
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
mov dword ptr [ebp + 0Ch], eax
jne short loc_792506
jmp near ptr loc_7924a1
loc_792552:
push dword ptr [edi + 8]
push offset aRedefinition_0
push 0BDCh
push edi
push ebx
jmp short loc_7924f4
loc_792563:
xor esi, esi
loc_792565:
test esi, esi
jne short loc_792570
loc_792569:
mov eax, 08007000Eh
jmp short loc_7925c2
loc_792570:
mov edi, dword ptr [ebp + 8]
push edi
call near ptr sub_781f55
test eax, eax
mov dword ptr [esi + 8], eax
jne short loc_79258a
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
jmp short loc_792569
loc_79258a:
mov ecx, dword ptr [ebx + 0Ch]
mov ecx, dword ptr [ecx + 014h]
mov dword ptr [eax + 020h], ecx
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 020h]
mov dword ptr [edi + 020h], eax
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [ebx + 04Ch]
mov dword ptr [eax + 024h], ecx
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 024h]
mov dword ptr [edi + 024h], eax
mov eax, dword ptr [ebx + 0Ch]
inc dword ptr [ebx + 04Ch]
mov eax, dword ptr [eax + 018h]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [eax + 018h], esi
loc_7925c0:
xor eax, eax
loc_7925c2:
pop edi
pop esi
loc_7925c4:
pop ebx
leave
ret 8
.text ends
end
