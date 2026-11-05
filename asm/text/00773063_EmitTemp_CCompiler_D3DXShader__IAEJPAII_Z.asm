.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z
public loc_773076
.text segment byte public use32 'CODE'
?EmitTemp@CCompiler@D3DXShader@@IAEJPAII@Z:
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jbe short loc_773076
push edi
mov edi, dword ptr [esp + 8]
or eax, 0FFFFFFFFh
rep stosd
pop edi
loc_773076:
xor eax, eax
ret 8
.text ends
end
