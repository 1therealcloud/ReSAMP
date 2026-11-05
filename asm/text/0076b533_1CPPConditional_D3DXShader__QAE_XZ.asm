.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CPPConditional@D3DXShader@@QAE@XZ
public loc_76b549
.text segment byte public use32 'CODE'
??1CPPConditional@D3DXShader@@QAE@XZ:
push esi
mov esi, dword ptr [ecx + 0Ch]
test esi, esi
je short loc_76b549
mov ecx, esi
call near ptr ??1CPPConditional@D3DXShader@@QAE@XZ
push esi
call near ptr _ZdlPv
pop ecx
loc_76b549:
pop esi
ret
.text ends
end
