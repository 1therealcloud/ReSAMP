.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CTErrors@D3DXShader@@QAE@XZ
public loc_76e426
public loc_76e438
.text segment byte public use32 'CODE'
??1CTErrors@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
cmp dword ptr [esi], 0
je short loc_76e438
push edi
loc_76e426:
mov eax, dword ptr [esi]
mov edi, dword ptr [eax]
push eax
call near ptr _ZdlPv
test edi, edi
pop ecx
mov dword ptr [esi], edi
jne short loc_76e426
pop edi
loc_76e438:
push dword ptr [esi + 018h]
call near ptr _ZdlPv
push dword ptr [esi + 01Ch]
call near ptr _ZdlPv
pop ecx
pop ecx
pop esi
ret
.text ends
end
