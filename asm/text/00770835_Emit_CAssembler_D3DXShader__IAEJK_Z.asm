.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Assure@CAssembler@D3DXShader@@IAEJI@Z:near
public ?Emit@CAssembler@D3DXShader@@IAEJK@Z
public loc_770855
.text segment byte public use32 'CODE'
?Emit@CAssembler@D3DXShader@@IAEJK@Z:
push esi
push 1
mov esi, ecx
call near ptr ?Assure@CAssembler@D3DXShader@@IAEJI@Z
test eax, eax
jl short loc_770855
mov eax, dword ptr [esi + 05Ch]
mov ecx, dword ptr [esi + 058h]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + eax*4], edx
inc dword ptr [esi + 05Ch]
xor eax, eax
loc_770855:
pop esi
ret 4
.text ends
end
