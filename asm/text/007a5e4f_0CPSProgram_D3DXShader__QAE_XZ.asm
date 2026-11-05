.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad0af:near
extern unk_881678:byte
public ??0CPSProgram@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CPSProgram@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
call near ptr sub_7ad0af
and dword ptr [esi + 013Ch], 0
mov dword ptr [esi], offset unk_881678
mov eax, esi
pop esi
ret
.text ends
end
