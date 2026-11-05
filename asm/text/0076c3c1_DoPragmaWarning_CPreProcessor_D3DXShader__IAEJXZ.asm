.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?SetWarningSpecifier@CTErrors@D3DXShader@@QAEJII@Z:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern Source:byte
extern _ZdlPv:near
extern _Znwj:near
extern aDefault_0:byte
extern aDisable:byte
extern aError:byte
extern aOnce:byte
extern unk_877924:byte
extern unk_877928:byte
extern unk_877930:byte
public ?DoPragmaWarning@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76c42e
public loc_76c44b
public loc_76c46c
public loc_76c485
public loc_76c49a
public loc_76c4b7
public loc_76c4ca
public loc_76c4e2
public loc_76c538
public loc_76c54e
public loc_76c56f
public loc_76c572
public loc_76c5ba
public loc_76c5bd
public loc_76c5fc
public loc_76c65e
public loc_76c6a9
public loc_76c6be
public loc_76c6c0
public loc_76c6e8
public loc_76c70c
public loc_76c723
public loc_76c726
public loc_76c74c
.text segment byte public use32 'CODE'
?DoPragmaWarning@CPreProcessor@D3DXShader@@IAEJXZ:
push ebp
mov ebp, esp
sub esp, 018h
and dword ptr [ebp - 8], 0
and dword ptr [ebp - 0Ch], 0
push ebx
push esi
mov ebx, ecx
mov ecx, dword ptr [ebx + 054h]
push edi
lea edi, [ebx + 060h]
push edi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76c6c0
cmp dword ptr [edi], 1
jne near ptr loc_76c6a9
push 2
lea esi, [ebx + 068h]
mov edi, offset unk_877928
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76c6a9
mov ecx, dword ptr [ebx + 054h]
lea eax, [ebx + 060h]
push eax
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76c6c0
and dword ptr [ebp - 4], 0
loc_76c42e:
mov eax, dword ptr [ebx + 060h]
cmp eax, 1
jne short loc_76c44b
push 2
mov edi, offset unk_877924
lea esi, [ebx + 068h]
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_76c6e8
loc_76c44b:
cmp eax, 9
jne short loc_76c4b7
mov eax, dword ptr [ebx + 068h]
push 5
mov edi, offset aOnce
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76c46c
mov dword ptr [ebp - 010h], 010h
jmp short loc_76c4e2
loc_76c46c:
push 6
mov edi, offset aError
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76c485
mov dword ptr [ebp - 010h], 0Fh
jmp short loc_76c4e2
loc_76c485:
push 8
mov edi, offset aDisable
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76c49a
and dword ptr [ebp - 010h], edx
jmp short loc_76c4e2
loc_76c49a:
mov esi, eax
push 8
mov edi, offset aDefault_0
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76c6a9
mov dword ptr [ebp - 010h], 0FFh
jmp short loc_76c4e2
loc_76c4b7:
cmp eax, 2
je short loc_76c4ca
cmp eax, 3
je short loc_76c4ca
cmp eax, 4
jne near ptr loc_76c6a9
loc_76c4ca:
mov eax, dword ptr [ebx + 068h]
cmp eax, 1
jb near ptr loc_76c6a9
cmp eax, 4
ja near ptr loc_76c6a9
mov dword ptr [ebp - 010h], eax
loc_76c4e2:
mov ecx, dword ptr [ebx + 054h]
lea edi, [ebx + 060h]
push edi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76c6c0
cmp dword ptr [edi], 1
jne near ptr loc_76c6a9
push 2
mov edi, offset unk_877930
lea esi, [ebx + 068h]
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76c6a9
mov ecx, dword ptr [ebx + 054h]
lea eax, [ebx + 060h]
push eax
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76c6c0
loc_76c538:
mov eax, dword ptr [ebx + 060h]
cmp eax, 2
je short loc_76c54e
cmp eax, 3
je short loc_76c54e
cmp eax, 4
jne near ptr loc_76c6a9
loc_76c54e:
mov eax, dword ptr [ebx + 068h]
mov esi, dword ptr [ebp - 4]
mov dword ptr [ebp - 018h], eax
mov eax, esi
not eax
inc eax
and eax, esi
cmp esi, eax
jne near ptr loc_76c5fc
test esi, esi
je short loc_76c56f
lea eax, [esi + esi*1]
jmp short loc_76c572
loc_76c56f:
xor eax, eax
inc eax
loc_76c572:
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 014h], edi
je near ptr loc_76c74c
push dword ptr [ebp - 8]
mov ecx, esi
mov esi, dword ptr [ebp - 8]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
call near ptr _ZdlPv
mov esi, dword ptr [ebp - 4]
test esi, esi
mov eax, dword ptr [ebp - 014h]
pop ecx
mov dword ptr [ebp - 8], eax
je short loc_76c5ba
lea eax, [esi + esi*1]
jmp short loc_76c5bd
loc_76c5ba:
xor eax, eax
inc eax
loc_76c5bd:
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 014h], edi
je near ptr loc_76c74c
push dword ptr [ebp - 0Ch]
mov ecx, esi
mov esi, dword ptr [ebp - 0Ch]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 014h]
mov esi, dword ptr [ebp - 4]
pop ecx
mov dword ptr [ebp - 0Ch], eax
loc_76c5fc:
mov eax, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [ecx + esi*4], eax
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ecx + esi*4], eax
mov ecx, dword ptr [ebx + 054h]
lea edi, [ebx + 060h]
push edi
push dword ptr [ebx + 080h]
inc esi
mov dword ptr [ebp - 4], esi
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl near ptr loc_76c6c0
cmp dword ptr [edi], 1
jne near ptr loc_76c538
lea eax, [ebx + 068h]
push 2
mov edi, offset Source
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je short loc_76c65e
mov esi, eax
push 2
mov edi, offset unk_877924
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76c538
loc_76c65e:
push 2
mov edi, offset Source
lea esi, [ebx + 068h]
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76c42e
mov ecx, dword ptr [ebx + 054h]
lea edi, [ebx + 060h]
push edi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl short loc_76c6c0
cmp dword ptr [edi], 1
jne near ptr loc_76c42e
push 2
mov edi, offset unk_877924
lea esi, [ebx + 068h]
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76c42e
loc_76c6a9:
mov eax, dword ptr [ebx + 060h]
cmp eax, 0Ch
je short loc_76c6be
cmp eax, 0Dh
je short loc_76c6be
mov ecx, dword ptr [ebx + 054h]
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
loc_76c6be:
xor esi, esi
loc_76c6c0:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
push 0
call near ptr _ZdlPv
add esp, 0Ch
pop edi
mov eax, esi
pop esi
mov dword ptr [ebx + 028h], 1
pop ebx
leave
ret
loc_76c6e8:
mov ecx, dword ptr [ebx + 054h]
lea edi, [ebx + 060h]
push edi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
mov esi, eax
test esi, esi
jl short loc_76c6c0
mov edi, dword ptr [edi]
cmp edi, 0Ch
je short loc_76c70c
cmp edi, 0Dh
jne short loc_76c6a9
loc_76c70c:
and dword ptr [ebp - 014h], 0
cmp dword ptr [ebp - 4], 0
jbe short loc_76c6be
mov edi, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 8]
sub eax, edi
mov dword ptr [ebp - 018h], eax
jmp short loc_76c726
loc_76c723:
mov eax, dword ptr [ebp - 018h]
loc_76c726:
push dword ptr [eax + edi*1]
lea ecx, [ebx + 4]
push dword ptr [edi]
call near ptr ?SetWarningSpecifier@CTErrors@D3DXShader@@QAEJII@Z
mov esi, eax
test esi, esi
jl short loc_76c6c0
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
add edi, 4
cmp eax, dword ptr [ebp - 4]
jb short loc_76c723
jmp near ptr loc_76c6be
loc_76c74c:
mov esi, 08007000Eh
jmp near ptr loc_76c6c0
.text ends
end
