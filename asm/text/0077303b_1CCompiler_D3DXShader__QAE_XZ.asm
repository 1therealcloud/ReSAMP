.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CCompiler@D3DXShader@@QAE@XZ
public loc_77304b
public loc_773058
.text segment byte public use32 'CODE'
??1CCompiler@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_77304b
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_77304b:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_773058
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_773058:
push dword ptr [esi + 018h]
call near ptr _ZdlPv
pop ecx
pop esi
ret
.text ends
end
