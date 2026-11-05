.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public ?PreformattedError@CTErrors@D3DXShader@@QAEJPBD@Z
public loc_76e5b0
public loc_76e5d1
public loc_76e5f6
.text segment byte public use32 'CODE'
?PreformattedError@CTErrors@D3DXShader@@QAEJPBD@Z:
mov eax, dword ptr [esp + 4]
push esi
push edi
mov edi, ecx
lea ecx, [eax + 1]
loc_76e5b0:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_76e5b0
sub eax, ecx
lea esi, [eax + 1]
lea eax, [esi + 4]
push eax
call near ptr _Znwj
test eax, eax
pop ecx
jne short loc_76e5d1
mov eax, 08007000Eh
jmp short loc_76e5f6
loc_76e5d1:
mov ecx, dword ptr [edi]
mov dword ptr [eax], ecx
lea ecx, [esi - 1]
add dword ptr [edi + 4], ecx
mov dword ptr [edi], eax
mov ecx, esi
mov esi, dword ptr [esp + 0Ch]
lea edi, [eax + 4]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
xor eax, eax
loc_76e5f6:
pop edi
pop esi
ret 4
.text ends
end
