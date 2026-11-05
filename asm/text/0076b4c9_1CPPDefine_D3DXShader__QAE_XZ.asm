.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CPPDefine@D3DXShader@@QAE@XZ
public loc_76b4d9
public loc_76b4e6
public loc_76b4fb
.text segment byte public use32 'CODE'
??1CPPDefine@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_76b4d9
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_76b4d9:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_76b4e6
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_76b4e6:
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_76b4fb
mov ecx, esi
call near ptr ??1CPPDefine@D3DXShader@@QAE@XZ
push esi
call near ptr _ZdlPv
pop ecx
loc_76b4fb:
pop esi
ret
.text ends
end
