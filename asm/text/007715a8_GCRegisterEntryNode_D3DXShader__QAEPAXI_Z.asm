.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CRegisterEntryNode@D3DXShader@@QAE@XZ:near
extern _ZdlPv:near
public ??_GCRegisterEntryNode@D3DXShader@@QAEPAXI@Z
public loc_7715be
.text segment byte public use32 'CODE'
??_GCRegisterEntryNode@D3DXShader@@QAEPAXI@Z:
push esi
mov esi, ecx
call near ptr ??1CRegisterEntryNode@D3DXShader@@QAE@XZ
test byte ptr [esp + 8], 1
je short loc_7715be
push esi
call near ptr _ZdlPv
pop ecx
loc_7715be:
mov eax, esi
pop esi
ret 4
.text ends
end
