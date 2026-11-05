.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CCommentBlock@D3DXShader@@QAE@K@Z:near
extern ??1CCommentBlock@D3DXShader@@QAE@XZ:near
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern ?Assure@CAssembler@D3DXShader@@IAEJI@Z:near
extern ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ:near
extern ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z:near
extern ?s_szVersionString@CAssembler@D3DXShader@@1PBDB:byte
extern _ZdlPv:near
extern _Znwj:near
extern _memmove:near
extern aDebugInfoExcee:byte
extern gta_empty_string:byte
public ?EmitDebugInfo@CAssembler@D3DXShader@@IAEJXZ
public loc_7712ef
public loc_7712fc
public loc_7712ff
public loc_771305
public loc_771308
public loc_77130e
public loc_771318
public loc_771351
public loc_77135d
public loc_771389
public loc_7713c9
public loc_7713da
public loc_7713ed
public loc_7713f0
public loc_7713fa
public loc_771421
public loc_771440
public loc_771463
public loc_77149f
public loc_77150e
public loc_771521
public loc_771546
public loc_77155e
public loc_771562
.text segment byte public use32 'CODE'
?EmitDebugInfo@CAssembler@D3DXShader@@IAEJXZ:
push ebp
mov ebp, esp
sub esp, 050h
push ebx
push esi
push edi
mov esi, ecx
push 047554244h
lea ecx, [ebp - 028h]
call near ptr ??0CCommentBlock@D3DXShader@@QAE@K@Z
push 0Ah
pop ecx
push 028h
xor eax, eax
lea edi, [ebp - 050h]
rep stosd
pop eax
xor ebx, ebx
push ebx
push 1
push eax
mov dword ptr [ebp - 050h], eax
lea eax, [ebp - 050h]
push eax
lea ecx, [ebp - 028h]
mov dword ptr [ebp - 0Ch], ebx
mov dword ptr [ebp - 8], ebx
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, ebx
mov dword ptr [ebp - 4], eax
jl near ptr loc_771562
mov eax, dword ptr [esi + 034h]
jmp short loc_7712ff
loc_7712ef:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_7712fc
cmp dword ptr [ecx + 4], 011h
je short loc_771305
loc_7712fc:
mov eax, dword ptr [eax + 0Ch]
loc_7712ff:
test eax, eax
jne short loc_7712ef
jmp short loc_771308
loc_771305:
mov ebx, dword ptr [eax + 8]
loc_771308:
test ebx, ebx
mov eax, ebx
je short loc_771318
loc_77130e:
inc dword ptr [ebp - 03Ch]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_77130e
loc_771318:
mov eax, dword ptr [ebp - 03Ch]
test eax, eax
je near ptr loc_771440
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 0Ch], edi
je short loc_771351
mov ecx, dword ptr [ebp - 03Ch]
xor eax, eax
rep stosd
mov eax, dword ptr [ebp - 03Ch]
shl eax, 3
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
jne short loc_77135d
loc_771351:
mov dword ptr [ebp - 4], 08007000Eh
jmp near ptr loc_771562
loc_77135d:
mov ecx, dword ptr [ebp - 03Ch]
mov edi, dword ptr [ebp - 8]
shl ecx, 3
mov dword ptr [ebp - 018h], ecx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
test ebx, ebx
rep stosb
mov edi, ebx
je short loc_7713fa
mov eax, dword ptr [ebp - 03Ch]
mov ecx, dword ptr [ebp - 8]
lea ebx, [ecx + eax*8 - 6]
loc_771389:
db 066h,081h,0Bh,0FFh,0FFh ; or word ptr [ebx], 0xffff
mov ax, word ptr [edi + 024h]
mov word ptr [ebx - 2], ax
mov eax, dword ptr [edi + 058h]
mov dword ptr [ebx + 2], eax
mov eax, dword ptr [edi + 020h]
test eax, eax
je short loc_7713f0
lea ecx, [ebp - 014h]
push ecx
push 7
push -1
push eax
lea ecx, [ebp - 028h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_771562
mov ecx, dword ptr [ebp - 014h]
xor eax, eax
cmp dword ptr [ebp - 044h], eax
mov dword ptr [ebp - 010h], eax
jbe short loc_7713da
loc_7713c9:
mov edx, dword ptr [ebp - 0Ch]
cmp dword ptr [edx + eax*4], ecx
je short loc_7713da
inc eax
cmp eax, dword ptr [ebp - 044h]
mov dword ptr [ebp - 010h], eax
jb short loc_7713c9
loc_7713da:
mov edx, dword ptr [ebp - 044h]
cmp eax, edx
jne short loc_7713ed
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [eax + edx*4], ecx
inc dword ptr [ebp - 044h]
mov eax, dword ptr [ebp - 010h]
loc_7713ed:
mov word ptr [ebx], ax
loc_7713f0:
mov edi, dword ptr [edi + 0Ch]
sub ebx, 8
test edi, edi
jne short loc_771389
loc_7713fa:
mov eax, dword ptr [ebp - 044h]
test eax, eax
je short loc_771421
lea ecx, [ebp - 040h]
push ecx
push 1
shl eax, 2
push eax
push dword ptr [ebp - 0Ch]
lea ecx, [ebp - 028h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_771562
loc_771421:
lea eax, [ebp - 038h]
push eax
push 1
push dword ptr [ebp - 018h]
lea ecx, [ebp - 028h]
push dword ptr [ebp - 8]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_771562
loc_771440:
mov eax, dword ptr [esi + 074h]
test eax, eax
je short loc_771463
lea ecx, [ebp - 02Ch]
push ecx
push 7
push -1
push eax
lea ecx, [ebp - 028h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_771562
loc_771463:
mov eax, dword ptr [esi + 06Ch]
test eax, eax
je short loc_77149f
lea ecx, [ebp - 048h]
push ecx
push 5
push dword ptr [esi + 070h]
lea ecx, [ebp - 028h]
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_771562
push 0
push 5
push 1
push offset gta_empty_string
lea ecx, [ebp - 028h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_771562
loc_77149f:
lea eax, [ebp - 04Ch]
push eax
push 5
push -1
push dword ptr ds:[?s_szVersionString@CAssembler@D3DXShader@@1PBDB]
lea ecx, [ebp - 028h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_771562
lea ecx, [ebp - 028h]
call near ptr ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ
mov edi, eax
cmp edi, 08000h
ja short loc_771546
push edi
mov ecx, esi
call near ptr ?Assure@CAssembler@D3DXShader@@IAEJI@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_771562
mov ecx, dword ptr [esi + 05Ch]
mov eax, dword ptr [esi + 058h]
lea ecx, [ecx*4 - 4]
push ecx
lea ecx, [eax + 4]
push ecx
lea eax, [eax + edi*4 + 4]
push eax
call near ptr _memmove
xor ecx, ecx
add esp, 0Ch
cmp dword ptr [ebp - 03Ch], ecx
jbe short loc_771521
mov eax, dword ptr [ebp - 8]
add eax, 4
loc_77150e:
mov edx, dword ptr [esi + 068h]
add edx, edi
shl edx, 2
add dword ptr [eax], edx
inc ecx
add eax, 8
cmp ecx, dword ptr [ebp - 03Ch]
jb short loc_77150e
loc_771521:
mov eax, dword ptr [esi + 058h]
push edi
add eax, 4
push eax
lea ecx, [ebp - 028h]
call near ptr ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_771562
add dword ptr [esi + 05Ch], edi
mov eax, dword ptr [esi + 05Ch]
add dword ptr [esi + 068h], edi
mov dword ptr [esi + 064h], eax
jmp short loc_77155e
loc_771546:
push offset aDebugInfoExcee
push 07EEh
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Warning@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_77155e:
and dword ptr [ebp - 4], 0
loc_771562:
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 8]
call near ptr _ZdlPv
pop ecx
pop ecx
lea ecx, [ebp - 028h]
call near ptr ??1CCommentBlock@D3DXShader@@QAE@XZ
mov eax, dword ptr [ebp - 4]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
