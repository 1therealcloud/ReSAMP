.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z:near
extern ?Open@CFile@D3DXCore@@QAEJPBXH@Z:near
extern __imp__GetFullPathNameA@16:byte
extern __imp__WideCharToMultiByte@32:byte
extern aFailedToOpenSo:byte
public ?InitializeFromFile@CPPInclude@D3DXShader@@QAEJPBXHPAVCTAlloc@2@PAVCTErrors@2@PAUID3DXInclude@@W4_D3DXINCLUDE_TYPE@@0@Z
public loc_76b64e
public loc_76b65c
public loc_76b6d7
public loc_76b70f
public loc_76b719
public loc_76b74e
public loc_76b77f
public loc_76b78f
public loc_76b7ab
.text segment byte public use32 'CODE'
?InitializeFromFile@CPPInclude@D3DXShader@@QAEJPBXHPAVCTAlloc@2@PAVCTErrors@2@PAUID3DXInclude@@W4_D3DXINCLUDE_TYPE@@0@Z:
push ebp
mov ebp, esp
sub esp, 0104h
push ebx
push esi
mov esi, dword ptr [ebp + 018h]
push edi
xor edi, edi
cmp dword ptr [ebp + 0Ch], edi
mov ebx, ecx
mov dword ptr [ebx + 058h], esi
je short loc_76b64e
push edi
push edi
push 0104h
lea eax, [ebp - 0104h]
push eax
push -1
push dword ptr [ebp + 8]
push edi
push 0FDE9h
call dword ptr ds:[__imp__WideCharToMultiByte@32]
lea eax, [ebp - 0104h]
mov dword ptr [ebp + 8], eax
loc_76b64e:
cmp esi, edi
je near ptr loc_76b6d7
mov eax, dword ptr [ebp + 8]
lea esi, [eax + 1]
loc_76b65c:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_76b65c
mov ecx, dword ptr [ebp + 010h]
sub eax, esi
lea esi, [eax + 1]
push esi
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
cmp eax, edi
mov dword ptr [ebx + 05Ch], eax
je near ptr loc_76b70f
mov ecx, esi
mov esi, dword ptr [ebp + 8]
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebx + 058h]
mov ecx, dword ptr [eax]
lea edi, [ebx + 068h]
push edi
lea esi, [ebx + 064h]
push esi
push dword ptr [ebp + 020h]
push dword ptr [ebx + 05Ch]
push dword ptr [ebp + 01Ch]
push eax
call dword ptr [ecx]
test eax, eax
mov dword ptr [ebp + 018h], eax
jge near ptr loc_76b78f
push dword ptr [ebp + 8]
push offset aFailedToOpenSo
push 05E3h
push 0
push dword ptr [ebp + 014h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
mov eax, dword ptr [ebp + 018h]
add esp, 014h
jmp near ptr loc_76b7ab
loc_76b6d7:
push edi
push edi
push edi
push dword ptr [ebp + 8]
mov edi, dword ptr ds:[__imp__GetFullPathNameA@16]
call edi
mov ecx, dword ptr [ebp + 010h]
mov esi, eax
lea eax, [esi + 1]
push eax
mov dword ptr [ebp + 018h], eax
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
test eax, eax
mov dword ptr [ebx + 060h], eax
je short loc_76b70f
push dword ptr [ebp + 018h]
mov ecx, dword ptr [ebp + 010h]
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
test eax, eax
mov dword ptr [ebx + 05Ch], eax
jne short loc_76b719
loc_76b70f:
mov eax, 08007000Eh
jmp near ptr loc_76b7ab
loc_76b719:
lea eax, [ebp + 0Ch]
push eax
push dword ptr [ebx + 060h]
push esi
push dword ptr [ebp + 8]
call edi
mov eax, dword ptr [ebx + 060h]
and byte ptr [esi + eax*1], 0
mov ecx, dword ptr [ebp + 018h]
mov esi, dword ptr [ebx + 060h]
mov edi, dword ptr [ebx + 05Ch]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
je short loc_76b74e
and byte ptr [eax], 0
loc_76b74e:
push 0
push dword ptr [ebx + 05Ch]
lea ecx, [ebx + 03Ch]
call near ptr ?Open@CFile@D3DXCore@@QAEJPBXH@Z
mov esi, eax
test esi, esi
jge short loc_76b77f
push dword ptr [ebp + 8]
push offset aFailedToOpenSo
push 05E3h
push 0
push dword ptr [ebp + 014h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
mov eax, esi
jmp short loc_76b7ab
loc_76b77f:
mov eax, dword ptr [ebx + 044h]
lea esi, [ebx + 064h]
mov dword ptr [esi], eax
mov eax, dword ptr [ebx + 048h]
lea edi, [ebx + 068h]
mov dword ptr [edi], eax
loc_76b78f:
push dword ptr [ebp + 014h]
mov ecx, ebx
push dword ptr [ebp + 010h]
push 1
push dword ptr [ebx + 05Ch]
push dword ptr [edi]
push dword ptr [esi]
call near ptr ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
jl short loc_76b7ab
xor eax, eax
loc_76b7ab:
pop edi
pop esi
pop ebx
leave
ret 01Ch
.text ends
end
