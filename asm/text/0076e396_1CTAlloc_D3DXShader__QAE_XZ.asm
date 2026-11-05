.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CTAlloc@D3DXShader@@QAE@XZ
public loc_76e39f
public loc_76e3b1
.text segment byte public use32 'CODE'
??1CTAlloc@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
cmp dword ptr [esi], 0
je short loc_76e3b1
push edi
loc_76e39f:
mov eax, dword ptr [esi]
mov edi, dword ptr [eax]
push eax
call near ptr _ZdlPv
test edi, edi
pop ecx
mov dword ptr [esi], edi
jne short loc_76e39f
pop edi
loc_76e3b1:
pop esi
ret
.text ends
end
