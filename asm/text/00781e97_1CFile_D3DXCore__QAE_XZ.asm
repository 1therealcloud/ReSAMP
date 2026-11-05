.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Close@CFile@D3DXCore@@QAEJXZ:near
public ??1CFile@D3DXCore@@QAE@XZ
public loc_781ea1
.text segment byte public use32 'CODE'
??1CFile@D3DXCore@@QAE@XZ:
cmp dword ptr [ecx], -1
je short loc_781ea1
jmp near ptr ?Close@CFile@D3DXCore@@QAEJXZ
loc_781ea1:
ret
.text ends
end
