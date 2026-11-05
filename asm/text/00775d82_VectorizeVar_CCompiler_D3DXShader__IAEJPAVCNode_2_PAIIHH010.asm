.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CopyPool@CBaseProgram@D3DXShader@@QAEIPAVCPool@2@@Z:near
extern ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:near
extern ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z:near
extern _D3DXGetTargetDescByName@12:near
public ?VectorizeVar@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH01001@Z
public loc_775dba
public loc_775ddd
public loc_775e14
public loc_775e23
public loc_775e26
public loc_775e47
public loc_775e5d
public loc_775e7d
public loc_775e8c
public loc_775eb0
public loc_775ebc
public loc_775ebe
.text segment byte public use32 'CODE'
?VectorizeVar@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH01001@Z:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
push esi
push edi
xor edi, edi
cmp dword ptr [ebp + 8], edi
mov esi, ecx
mov dword ptr [ebp - 8], edi
mov dword ptr [ebp - 0Ch], edi
je near ptr loc_775eb0
cmp dword ptr [ebp + 014h], edi
jne short loc_775dba
mov eax, dword ptr [ebp + 024h]
cmp eax, edi
je short loc_775dba
mov dword ptr [ebp + 01Ch], eax
lea eax, [ebp - 0Ch]
mov dword ptr [ebp + 020h], eax
mov dword ptr [ebp + 014h], 1
loc_775dba:
cmp dword ptr [ebp + 018h], edi
jne near ptr loc_775e8c
cmp dword ptr [ebp + 028h], edi
je near ptr loc_775e8c
cmp dword ptr [esi + 050h], edi
jne near ptr loc_775e8c
xor ebx, ebx
mov dword ptr [ebp + 024h], edi
mov dword ptr [ebp - 4], edi
loc_775ddd:
mov eax, dword ptr [ebp + 028h]
mov eax, dword ptr [eax + 8]
cmp dword ptr [eax + 4], 010h
jne short loc_775e26
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 010h]
test eax, eax
mov edi, dword ptr [ecx + 018h]
je short loc_775e23
lea ecx, [ebp - 018h]
push ecx
push 0
push dword ptr [eax + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_775e26
mov eax, dword ptr [esi + 010h]
cmp eax, dword ptr [ebp - 014h]
jne short loc_775e14
mov ebx, edi
jmp short loc_775e26
loc_775e14:
and eax, 0FFFF0000h
cmp eax, dword ptr [ebp - 014h]
jne short loc_775e26
mov dword ptr [ebp + 024h], edi
jmp short loc_775e26
loc_775e23:
mov dword ptr [ebp - 4], edi
loc_775e26:
mov eax, dword ptr [ebp + 028h]
mov eax, dword ptr [eax + 0Ch]
xor edi, edi
cmp eax, edi
mov dword ptr [ebp + 028h], eax
jne short loc_775ddd
cmp ebx, edi
jne short loc_775e47
mov ebx, dword ptr [ebp + 024h]
cmp ebx, edi
jne short loc_775e47
mov ebx, dword ptr [ebp - 4]
cmp ebx, edi
je short loc_775e8c
loc_775e47:
push dword ptr [ebp + 010h]
mov ecx, dword ptr [esi + 8]
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
cmp eax, edi
jne short loc_775e5d
mov eax, 080004005h
jmp short loc_775ebe
loc_775e5d:
mov ecx, dword ptr [esi + 8]
push eax
call near ptr ?CopyPool@CBaseProgram@D3DXShader@@QAEIPAVCPool@2@@Z
mov ecx, dword ptr [esi + 8]
push eax
mov dword ptr [ebp + 010h], eax
call near ptr ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
cmp eax, edi
jne short loc_775e7d
mov eax, 08007000Eh
jmp short loc_775ebe
loc_775e7d:
or word ptr [eax + 4], 0620h
mov dword ptr [eax], ebx
mov dword ptr [ebp + 018h], 1
loc_775e8c:
lea eax, [ebp - 8]
push eax
push dword ptr [ebp + 020h]
mov ecx, esi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr ?VectorizeType@CCompiler@D3DXShader@@IAEJPAVCNode@2@PAIIHH011@Z
cmp eax, edi
jl short loc_775ebe
loc_775eb0:
mov eax, dword ptr [ebp + 02Ch]
cmp eax, edi
je short loc_775ebc
mov ecx, dword ptr [ebp - 8]
mov dword ptr [eax], ecx
loc_775ebc:
xor eax, eax
loc_775ebe:
pop edi
pop esi
pop ebx
leave
ret 028h
.text ends
end
