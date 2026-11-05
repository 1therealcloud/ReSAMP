.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CPPBlock@D3DXShader@@QAE@XZ
public loc_76b87d
.text segment byte public use32 'CODE'
??1CPPBlock@D3DXShader@@QAE@XZ:
push esi
mov esi, dword ptr [ecx + 4]
test esi, esi
je short loc_76b87d
mov ecx, esi
call near ptr ??1CPPBlock@D3DXShader@@QAE@XZ
push esi
call near ptr _ZdlPv
pop ecx
loc_76b87d:
pop esi
ret
.text ends
end
