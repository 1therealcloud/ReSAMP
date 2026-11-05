.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXGetTargetDescByName@12:near
public ?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PAV32@PAPBD@Z
public loc_773b9b
public loc_773bcb
public loc_773bda
public loc_773c07
public loc_773c0a
public loc_773c20
public loc_773c36
public loc_773c41
public loc_773c50
public loc_773c63
public loc_773c6f
public loc_773c74
public loc_773c76
.text segment byte public use32 'CODE'
?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PAV32@PAPBD@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
and dword ptr [ebp - 010h], 0
or dword ptr [ebp - 4], 0FFFFFFFFh
and dword ptr [ebp - 0Ch], 0
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
test eax, eax
je near ptr loc_773c74
cmp dword ptr [eax + 4], 3
jne near ptr loc_773c74
mov eax, dword ptr [eax + 01Ch]
test eax, eax
mov dword ptr [ebp - 8], eax
je near ptr loc_773c63
push esi
push edi
loc_773b9b:
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax + 8]
test esi, esi
je near ptr loc_773c50
cmp dword ptr [esi + 4], 5
jne near ptr loc_773c50
cmp dword ptr [esi + 010h], 2
jne near ptr loc_773c50
mov eax, dword ptr [ebp + 8]
test eax, eax
je near ptr loc_773c50
mov ecx, dword ptr [esi + 024h]
loc_773bcb:
mov edx, dword ptr [eax + 8]
cmp ecx, dword ptr [edx + 018h]
je short loc_773bda
mov eax, dword ptr [eax + 0Ch]
test eax, eax
jne short loc_773bcb
loc_773bda:
test eax, eax
je short loc_773c50
mov edi, dword ptr [esi + 018h]
cmp dword ptr [edi + 03Ch], 0
je short loc_773c50
mov eax, dword ptr [edi + 01Ch]
xor ecx, ecx
test eax, eax
je short loc_773c0a
lea ecx, [ebp - 01Ch]
push ecx
push 0
push dword ptr [eax + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_773c07
mov ecx, dword ptr [ebp - 018h]
jmp short loc_773c0a
loc_773c07:
or ecx, 0FFFFFFFFh
loc_773c0a:
mov eax, ecx
and eax, 0FFFF0000h
je short loc_773c20
mov edx, dword ptr [ebx + 010h]
and edx, 0FFFF0000h
cmp eax, edx
jne short loc_773c50
loc_773c20:
mov eax, ecx
and eax, 0FFFFh
je short loc_773c36
mov edx, dword ptr [ebx + 010h]
and edx, 0FFFFh
cmp eax, edx
jne short loc_773c50
loc_773c36:
cmp dword ptr [ebp - 4], -1
je short loc_773c41
cmp ecx, dword ptr [ebp - 4]
jbe short loc_773c50
loc_773c41:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 0Ch], eax
loc_773c50:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
mov dword ptr [ebp - 8], eax
jne near ptr loc_773b9b
pop edi
pop esi
loc_773c63:
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_773c6f
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [eax], ecx
loc_773c6f:
mov eax, dword ptr [ebp - 010h]
jmp short loc_773c76
loc_773c74:
xor eax, eax
loc_773c76:
pop ebx
leave
ret 8
.text ends
end
