.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Create@CConstantTable@D3DXShader@@SGJIPAPAV12@@Z:near
extern _D3DXFindShaderComment@16:near
public _D3DXGetShaderConstantTable@8
public loc_765f68
public loc_765f73
public loc_765f7a
public loc_765fb4
public loc_765fb7
public loc_765fea
public loc_765feb
.text segment byte public use32 'CODE'
_D3DXGetShaderConstantTable@8:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
mov ebx, dword ptr [ebp + 0Ch]
test ebx, ebx
push esi
je short loc_765f68
and dword ptr [ebx], 0
loc_765f68:
mov esi, dword ptr [ebp + 8]
test esi, esi
je short loc_765f73
test ebx, ebx
jne short loc_765f7a
loc_765f73:
mov eax, 08876086Ch
jmp short loc_765feb
loc_765f7a:
lea eax, [ebp + 0Ch]
push eax
lea eax, [ebp - 4]
push eax
push 042415443h
push esi
call near ptr _D3DXFindShaderComment@16
test eax, eax
jl short loc_765feb
cmp eax, 1
push edi
jne short loc_765fb4
mov ecx, dword ptr [esi]
xor eax, eax
lea edi, [ebp - 018h]
stosd
stosd
stosd
stosd
stosd
push 014h
pop eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 010h], ecx
lea esi, [ebp - 018h]
mov dword ptr [ebp + 0Ch], eax
jmp short loc_765fb7
loc_765fb4:
mov esi, dword ptr [ebp - 4]
loc_765fb7:
lea eax, [ebp + 8]
push eax
push dword ptr [ebp + 0Ch]
call near ptr ?Create@CConstantTable@D3DXShader@@SGJIPAPAV12@@Z
test eax, eax
jl short loc_765fea
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov ecx, dword ptr [ebp + 0Ch]
mov edi, eax
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebx], eax
xor eax, eax
loc_765fea:
pop edi
loc_765feb:
pop esi
pop ebx
leave
ret 8
.text ends
end
