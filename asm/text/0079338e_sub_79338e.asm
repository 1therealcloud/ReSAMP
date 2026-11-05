.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z:near
extern ?End@CPreProcessor@D3DXShader@@QAEJXZ:near
public sub_79338e
.text segment byte public use32 'CODE'
sub_79338e:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
push 1
call near ptr ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z
mov ecx, dword ptr [esi + 4]
call near ptr ?End@CPreProcessor@D3DXShader@@QAEJXZ
xor eax, eax
pop esi
ret
.text ends
end
