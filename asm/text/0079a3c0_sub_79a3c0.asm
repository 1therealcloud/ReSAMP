.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aInputs:byte
extern aOutputs:byte
extern aParameters:byte
extern aSFunctionDoesN:byte
extern aSIntrinsicFunc:byte
extern aS_3:byte
extern aUndeclaredIden:byte
extern gta_empty_string:byte
extern sub_783021:near
extern sub_7921dc:near
extern sub_79270f:near
extern sub_7930de:near
extern sub_7931f4:near
extern sub_793567:near
extern sub_793eb2:near
extern sub_7941e0:near
extern sub_79665b:near
extern sub_796dfa:near
extern sub_796f1a:near
extern sub_798d2f:near
extern sub_7994a6:near
public sub_79a3c0
public loc_79a409
public loc_79a40b
public loc_79a416
public loc_79a444
public loc_79a476
public loc_79a47b
public loc_79a4a5
public loc_79a4d1
public loc_79a4d6
public loc_79a4f2
public loc_79a4fc
public loc_79a516
public loc_79a53f
public loc_79a552
public loc_79a577
public loc_79a57a
public loc_79a596
public loc_79a598
public loc_79a5c1
public loc_79a5c3
public loc_79a608
public loc_79a6a4
public loc_79a6c5
public loc_79a6cb
public loc_79a6ce
public loc_79a6e1
public loc_79a714
public loc_79a71a
public loc_79a722
public loc_79a733
public loc_79a735
public loc_79a757
public loc_79a77c
public loc_79a77e
public loc_79a7d3
public loc_79a7da
public loc_79a7de
public loc_79a7f7
public loc_79a812
public loc_79a81c
public loc_79a83a
public loc_79a846
public loc_79a84b
public loc_79a858
public loc_79a864
public loc_79a871
public loc_79a87e
public loc_79a883
public loc_79a885
.text segment byte public use32 'CODE'
sub_79a3c0:
push ebp
mov ebp, esp
sub esp, 034h
mov eax, dword ptr [ebp + 8]
push ebx
xor ebx, ebx
cmp eax, ebx
push esi
mov esi, ecx
mov dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 014h], ebx
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 02Ch], ebx
mov dword ptr [ebp - 020h], ebx
mov dword ptr [ebp - 034h], ebx
je near ptr loc_79a883
cmp dword ptr [eax + 4], 2
jne near ptr loc_79a883
push edi
lea edi, [eax + 010h]
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
mov dword ptr [ebp - 010h], edi
je short loc_79a409
mov eax, dword ptr [eax + 01Ch]
jmp short loc_79a40b
loc_79a409:
xor eax, eax
loc_79a40b:
cmp dword ptr [ebp + 010h], ebx
push 6
pop ecx
je short loc_79a416
push 016h
pop ecx
loc_79a416:
lea edx, [ebp - 4]
push edx
lea edx, [ebp - 014h]
push edx
push ecx
push dword ptr [esi + 0Ch]
mov ecx, esi
push dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], ebx
push eax
push edi
push 2
call near ptr sub_79665b
cmp eax, ebx
jl near ptr loc_79a846
jne short loc_79a444
mov dword ptr [ebp + 8], 1
loc_79a444:
cmp dword ptr [ebp + 010h], ebx
jne short loc_79a476
cmp dword ptr [ebp + 8], ebx
jne near ptr loc_79a4fc
lea eax, [ebp - 4]
push eax
lea eax, [ebp - 8]
push eax
push dword ptr [ebp + 0Ch]
mov ecx, esi
push edi
call near ptr sub_793567
cmp eax, ebx
jl near ptr loc_79a846
jne short loc_79a47b
mov dword ptr [ebp + 8], 1
loc_79a476:
cmp dword ptr [ebp + 8], ebx
jne short loc_79a4a5
loc_79a47b:
lea eax, [ebp - 4]
push eax
lea eax, [ebp - 014h]
push eax
push 2
push dword ptr [esi + 0Ch]
mov ecx, esi
push ebx
push ebx
push edi
push 2
call near ptr sub_79665b
cmp eax, ebx
jl near ptr loc_79a846
jne short loc_79a4a5
mov dword ptr [ebp + 8], 1
loc_79a4a5:
cmp dword ptr [ebp + 010h], ebx
jne short loc_79a4d1
cmp dword ptr [ebp + 8], ebx
jne short loc_79a4f2
lea eax, [ebp - 4]
push eax
lea eax, [ebp - 8]
push eax
push ebx
push edi
mov ecx, esi
call near ptr sub_793567
cmp eax, ebx
jl near ptr loc_79a846
jne short loc_79a4d6
mov dword ptr [ebp + 8], 1
loc_79a4d1:
cmp dword ptr [ebp + 8], ebx
jne short loc_79a4f2
loc_79a4d6:
push dword ptr [edi + 8]
push offset aUndeclaredIden
push 0BBCh
push edi
push esi
call near ptr sub_7921dc
add esp, 014h
jmp near ptr loc_79a846
loc_79a4f2:
mov eax, dword ptr [ebp - 8]
cmp eax, ebx
je short loc_79a4fc
mov dword ptr [ebp - 014h], eax
loc_79a4fc:
mov ebx, dword ptr [ebp + 0Ch]
lea eax, [ebp - 02Ch]
mov dword ptr [ebp - 018h], eax
lea eax, [ebp - 020h]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + 024h]
jmp near ptr loc_79a6ce
loc_79a516:
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
and dword ptr [ebp + 8], 0
test ecx, ecx
mov dword ptr [ebp - 030h], edx
je short loc_79a53f
mov edi, dword ptr [ecx + 8]
cmp dword ptr [edi + 4], 0Bh
mov edi, dword ptr [ebp - 010h]
jne short loc_79a53f
mov eax, ecx
mov dword ptr [ebp + 8], 1
mov dword ptr [ebp - 028h], eax
loc_79a53f:
cmp dword ptr [ebp + 010h], 0
je short loc_79a552
mov ecx, dword ptr [edx + 018h]
test byte ptr [ecx + 01Ch], 040h
je near ptr loc_79a6cb
loc_79a552:
test ebx, ebx
je near ptr loc_79a6c5
mov eax, dword ptr [ebp - 030h]
mov eax, dword ptr [eax + 018h]
mov edi, dword ptr [eax + 020h]
mov dword ptr [ebp - 024h], eax
mov eax, dword ptr [ebx + 8]
xor esi, esi
cmp eax, esi
je short loc_79a577
mov eax, dword ptr [eax + 010h]
mov dword ptr [ebp + 8], eax
jmp short loc_79a57a
loc_79a577:
mov dword ptr [ebp + 8], esi
loc_79a57a:
push 014h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79a596
push offset aInputs
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_79a598
loc_79a596:
xor eax, eax
loc_79a598:
cmp eax, esi
mov ecx, dword ptr [ebp - 018h]
mov dword ptr [ecx], eax
je near ptr loc_79a846
push 014h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79a5c1
push offset aOutputs
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_79a5c3
loc_79a5c1:
xor eax, eax
loc_79a5c3:
cmp eax, esi
mov ecx, dword ptr [ebp - 01Ch]
mov dword ptr [ecx], eax
je near ptr loc_79a846
mov eax, dword ptr [ebp - 024h]
test byte ptr [eax + 01Ch], 010h
mov esi, dword ptr [ebp - 0Ch]
je short loc_79a608
push 0
push dword ptr [ebp + 8]
mov ecx, esi
push edi
call near ptr sub_793eb2
test eax, eax
mov ecx, esi
push 0
je near ptr loc_79a714
push 0
push dword ptr [ebx + 8]
push edi
call near ptr sub_796f1a
mov ecx, dword ptr [ebp - 018h]
mov ecx, dword ptr [ecx]
mov dword ptr [ecx + 8], eax
loc_79a608:
mov eax, dword ptr [ebp - 024h]
test byte ptr [eax + 01Ch], 020h
je near ptr loc_79a6a4
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr sub_79270f
test eax, eax
jne near ptr loc_79a71a
push eax
push edi
push dword ptr [ebp + 8]
mov ecx, esi
call near ptr sub_793eb2
test eax, eax
je near ptr loc_79a71a
push dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 030h]
push dword ptr [eax + 014h]
mov ecx, esi
call near ptr sub_796dfa
mov edi, eax
test edi, edi
je near ptr loc_79a846
mov ecx, dword ptr [ebp - 0Ch]
push 0
push 0
push edi
push dword ptr [ebp + 8]
call near ptr sub_796f1a
mov esi, eax
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
test esi, esi
je near ptr loc_79a846
mov ecx, dword ptr [ebp - 0Ch]
push 1
push esi
push dword ptr [ebx + 8]
push 015h
call near ptr sub_7994a6
mov edi, eax
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
test edi, edi
je near ptr loc_79a846
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
mov esi, dword ptr [ebp - 0Ch]
mov dword ptr [eax + 8], edi
loc_79a6a4:
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax]
mov ebx, dword ptr [ebx + 0Ch]
mov edi, dword ptr [ebp - 010h]
add eax, 0Ch
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
add eax, 0Ch
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr [ebp - 028h]
jmp short loc_79a6cb
loc_79a6c5:
cmp dword ptr [ebp + 8], 0
je short loc_79a6e1
loc_79a6cb:
mov eax, dword ptr [eax + 0Ch]
loc_79a6ce:
test eax, eax
mov dword ptr [ebp - 028h], eax
jne near ptr loc_79a516
test ebx, ebx
jne near ptr loc_79a7d3
loc_79a6e1:
test eax, eax
jne near ptr loc_79a7d3
push 050h
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_79a733
xor ecx, ecx
cmp dword ptr [ebp - 8], ebx
push edi
setne cl
push 1
push ebx
push ebx
add ecx, 019h
push ecx
push ebx
mov ecx, eax
call near ptr sub_783021
mov edi, eax
jmp short loc_79a735
loc_79a714:
push dword ptr [ebp + 8]
push edi
jmp short loc_79a722
loc_79a71a:
push 0
push edi
push dword ptr [ebp + 8]
mov ecx, esi
loc_79a722:
mov eax, dword ptr [ebp - 010h]
push dword ptr [eax + 8]
push eax
call near ptr sub_7941e0
jmp near ptr loc_79a846
loc_79a733:
xor edi, edi
loc_79a735:
cmp edi, ebx
je near ptr loc_79a846
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [eax + 020h]
cmp ecx, ebx
je short loc_79a757
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
cmp eax, ebx
mov dword ptr [edi + 010h], eax
je near ptr loc_79a83a
loc_79a757:
mov eax, dword ptr [ebp - 4]
push 014h
mov dword ptr [edi + 020h], eax
mov dword ptr [ebp - 4], ebx
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_79a77c
push offset aParameters
push ebx
push ebx
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_79a77e
loc_79a77c:
xor eax, eax
loc_79a77e:
cmp eax, ebx
mov dword ptr [edi + 024h], eax
je near ptr loc_79a83a
mov ecx, dword ptr [ebp - 02Ch]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [ebp - 020h]
mov eax, dword ptr [edi + 024h]
mov dword ptr [eax + 0Ch], ecx
xor ebx, ebx
push edi
mov ecx, esi
mov dword ptr [ebp - 020h], ebx
call near ptr sub_7931f4
push edi
mov ecx, esi
call near ptr sub_7930de
test eax, eax
je near ptr loc_79a84b
push edi
mov ecx, esi
call near ptr sub_798d2f
mov esi, eax
test esi, esi
je near ptr loc_79a84b
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
mov edi, esi
jmp short loc_79a84b
loc_79a7d3:
mov eax, dword ptr [ebp + 0Ch]
xor ecx, ecx
jmp short loc_79a7de
loc_79a7da:
mov eax, dword ptr [eax + 0Ch]
inc ecx
loc_79a7de:
test eax, eax
jne short loc_79a7da
cmp dword ptr [ebp - 8], 0
mov eax, offset aS_3
jne short loc_79a812
cmp ecx, 1
jne short loc_79a7f7
mov eax, offset gta_empty_string
loc_79a7f7:
push eax
push ecx
push dword ptr [edi + 8]
push offset aSFunctionDoesN
push 0BC5h
push edi
push esi
call near ptr sub_7921dc
add esp, 01Ch
jmp short loc_79a846
loc_79a812:
cmp ecx, 1
jne short loc_79a81c
mov eax, offset gta_empty_string
loc_79a81c:
push eax
push ecx
push dword ptr [edi + 8]
push offset aSIntrinsicFunc
push 0BC5h
push edi
push esi
call near ptr sub_7921dc
mov edi, dword ptr [ebp - 034h]
add esp, 01Ch
xor ebx, ebx
loc_79a83a:
cmp edi, ebx
je short loc_79a846
mov eax, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [eax]
loc_79a846:
mov ebx, dword ptr [ebp - 02Ch]
xor edi, edi
loc_79a84b:
mov ecx, dword ptr [ebp - 8]
test ecx, ecx
je short loc_79a858
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a858:
test ebx, ebx
je short loc_79a864
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_79a864:
mov ecx, dword ptr [ebp - 020h]
test ecx, ecx
je short loc_79a871
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a871:
mov ecx, dword ptr [ebp - 4]
test ecx, ecx
je short loc_79a87e
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_79a87e:
mov eax, edi
pop edi
jmp short loc_79a885
loc_79a883:
xor eax, eax
loc_79a885:
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
