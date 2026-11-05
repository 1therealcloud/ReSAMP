.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
public ?GetShaderCode@CAssembler@D3DXShader@@IAEJPAPAUID3DXBuffer@@@Z
public loc_771643
.text segment byte public use32 'CODE'
?GetShaderCode@CAssembler@D3DXShader@@IAEJPAPAUID3DXBuffer@@@Z:
push ebp
mov ebp, esp
push ecx
push esi
lea eax, [ebp - 4]
push eax
mov esi, ecx
mov eax, dword ptr [esi + 05Ch]
shl eax, 2
push eax
call near ptr ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
test eax, eax
jl short loc_771643
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax]
push ebx
push edi
push eax
call dword ptr [ecx + 010h]
mov esi, dword ptr [esi + 058h]
mov ebx, eax
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov edi, eax
mov ecx, ebx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, dword ptr [ebp + 8]
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp - 4]
pop edi
mov dword ptr [eax], ecx
xor eax, eax
pop ebx
loc_771643:
pop esi
leave
ret 4
.text ends
end
