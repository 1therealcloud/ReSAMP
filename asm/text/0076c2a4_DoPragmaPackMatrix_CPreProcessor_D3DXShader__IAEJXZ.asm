.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern aColumn_major:byte
extern aRow_major:byte
extern unk_877924:byte
extern unk_877928:byte
public ?DoPragmaPackMatrix@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76c323
public loc_76c328
public loc_76c361
public loc_76c36e
public loc_76c387
public loc_76c3a0
public loc_76c3b2
public loc_76c3b4
public loc_76c3b6
.text segment byte public use32 'CODE'
?DoPragmaPackMatrix@CPreProcessor@D3DXShader@@IAEJXZ:
push ecx
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 054h]
push ebp
lea ebp, [ebx + 060h]
push ebp
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76c3b6
mov eax, dword ptr [ebp]
cmp eax, 1
push esi
push edi
jne near ptr loc_76c3a0
push 2
lea esi, [ebx + 068h]
mov edi, offset unk_877928
pop ecx
xor edx, edx
repe cmpsb
jne near ptr loc_76c3a0
mov ecx, dword ptr [ebx + 054h]
push ebp
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76c3b4
cmp dword ptr [ebp], 9
jne short loc_76c323
mov eax, dword ptr [ebx + 068h]
mov ecx, dword ptr [ebx + 054h]
push ebp
push dword ptr [ebx + 080h]
mov dword ptr [esp + 018h], eax
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76c3b4
jmp short loc_76c328
loc_76c323:
and dword ptr [esp + 010h], 0
loc_76c328:
mov eax, dword ptr [ebp]
cmp eax, 1
jne short loc_76c3a0
push 2
mov edi, offset unk_877924
lea esi, [ebx + 068h]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76c3a0
mov ecx, dword ptr [ebx + 054h]
push ebp
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl short loc_76c3b4
mov eax, dword ptr [ebp]
cmp eax, 0Ch
je short loc_76c361
cmp eax, 0Dh
jne short loc_76c3a0
loc_76c361:
mov edx, dword ptr [esp + 010h]
test edx, edx
jne short loc_76c36e
and dword ptr [ebx + 024h], edx
jmp short loc_76c3b2
loc_76c36e:
push 0Ah
mov edi, offset aRow_major
mov esi, edx
pop ecx
xor ebp, ebp
repe cmpsb
jne short loc_76c387
mov dword ptr [ebx + 024h], 0400h
jmp short loc_76c3b2
loc_76c387:
mov esi, edx
push 0Dh
mov edi, offset aColumn_major
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76c3a0
mov dword ptr [ebx + 024h], 0800h
jmp short loc_76c3b2
loc_76c3a0:
cmp eax, 0Ch
je short loc_76c3b2
cmp eax, 0Dh
je short loc_76c3b2
mov ecx, dword ptr [ebx + 054h]
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
loc_76c3b2:
xor eax, eax
loc_76c3b4:
pop edi
pop esi
loc_76c3b6:
pop ebp
mov dword ptr [ebx + 028h], 1
pop ebx
pop ecx
ret
.text ends
end
