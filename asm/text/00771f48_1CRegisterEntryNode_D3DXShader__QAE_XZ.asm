.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCRegisterEntryNode@D3DXShader@@QAEPAXI@Z:near
extern _ZdlPv:near
public ??1CRegisterEntryNode@D3DXShader@@QAE@XZ
public loc_771f62
.text segment byte public use32 'CODE'
??1CRegisterEntryNode@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
push dword ptr [esi]
call near ptr _ZdlPv
pop ecx
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
pop esi
je short loc_771f62
push 1
call near ptr ??_GCRegisterEntryNode@D3DXShader@@QAEPAXI@Z
loc_771f62:
ret
.text ends
end
