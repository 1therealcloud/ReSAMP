.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad0af:near
extern unk_880780:byte
public ??0CPSLegacyProgram@D3DXShader@@QAE@XZ
.text segment byte public use32 'CODE'
??0CPSLegacyProgram@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
call near ptr sub_7ad0af
or dword ptr [esi + 01F8h], 0FFFFFFFFh
xor eax, eax
mov dword ptr [esi + 0140h], eax
mov dword ptr [esi + 0144h], eax
mov dword ptr [esi + 0204h], eax
mov dword ptr [esi], offset unk_880780
mov eax, esi
pop esi
ret
.text ends
end
