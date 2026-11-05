.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CFragmentInfo@D3DXShader@@QAE@XZ:near
extern _ZdlPv:near
public ??_GCFragmentInfo@D3DXShader@@QAEPAXI@Z
public loc_771965
.text segment byte public use32 'CODE'
??_GCFragmentInfo@D3DXShader@@QAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CFragmentInfo@D3DXShader@@QAE@XZ
test byte ptr [esp + 8], 1
je short loc_771965
push esi
call near ptr _ZdlPv
pop ecx
loc_771965:
mov eax, esi
pop esi
ret 4
.text ends
end
