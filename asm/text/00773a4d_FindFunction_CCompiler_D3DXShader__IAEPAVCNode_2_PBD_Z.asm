.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXGetTargetDescByName@12:near
public ?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PBD@Z
public loc_773a83
public loc_773aae
public loc_773acc
public loc_773ad0
public loc_773ad5
public loc_773b06
public loc_773b09
public loc_773b1d
public loc_773b31
public loc_773b3c
public loc_773b42
public loc_773b55
public loc_773b5a
public loc_773b5c
.text segment byte public use32 'CODE'
?FindFunction@CCompiler@D3DXShader@@IAEPAVCNode@2@PBD@Z:
push ebp
mov ebp, esp
sub esp, 018h
and dword ptr [ebp - 0Ch], 0
or dword ptr [ebp - 4], 0FFFFFFFFh
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
test eax, eax
je near ptr loc_773b5a
cmp dword ptr [eax + 4], 3
jne near ptr loc_773b5a
mov eax, dword ptr [eax + 01Ch]
test eax, eax
mov dword ptr [ebp - 8], eax
je near ptr loc_773b55
push esi
push edi
loc_773a83:
mov eax, dword ptr [ebp - 8]
mov edi, dword ptr [eax + 8]
test edi, edi
je near ptr loc_773b42
cmp dword ptr [edi + 4], 5
jne near ptr loc_773b42
cmp dword ptr [edi + 010h], 2
jne near ptr loc_773b42
mov eax, dword ptr [edi + 014h]
mov esi, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 018h]
loc_773aae:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_773ad0
test cl, cl
je short loc_773acc
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_773ad0
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_773aae
loc_773acc:
xor eax, eax
jmp short loc_773ad5
loc_773ad0:
sbb eax, eax
sbb eax, -1
loc_773ad5:
test eax, eax
jne short loc_773b42
mov edi, dword ptr [edi + 018h]
cmp dword ptr [edi + 03Ch], eax
je short loc_773b42
test byte ptr [edi + 018h], 2
jne short loc_773b42
mov eax, dword ptr [edi + 01Ch]
xor ecx, ecx
cmp eax, ecx
je short loc_773b09
lea edx, [ebp - 018h]
push edx
push ecx
push dword ptr [eax + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_773b06
mov ecx, dword ptr [ebp - 014h]
jmp short loc_773b09
loc_773b06:
or ecx, 0FFFFFFFFh
loc_773b09:
mov eax, ecx
mov edx, 0FFFF0000h
and eax, edx
je short loc_773b1d
mov esi, dword ptr [ebx + 010h]
and esi, edx
cmp eax, esi
jne short loc_773b42
loc_773b1d:
mov eax, ecx
mov edx, 0FFFFh
and eax, edx
je short loc_773b31
mov esi, dword ptr [ebx + 010h]
and esi, edx
cmp eax, esi
jne short loc_773b42
loc_773b31:
cmp dword ptr [ebp - 4], -1
je short loc_773b3c
cmp ecx, dword ptr [ebp - 4]
jbe short loc_773b42
loc_773b3c:
mov dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 4], ecx
loc_773b42:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
mov dword ptr [ebp - 8], eax
jne near ptr loc_773a83
pop edi
pop esi
loc_773b55:
mov eax, dword ptr [ebp - 0Ch]
jmp short loc_773b5c
loc_773b5a:
xor eax, eax
loc_773b5c:
pop ebx
leave
ret 4
.text ends
end
