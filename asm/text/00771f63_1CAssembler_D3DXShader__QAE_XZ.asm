.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCFragmentInfo@D3DXShader@@QAEPAXI@Z:near
extern _ZdlPv:near
public ??1CAssembler@D3DXShader@@QAE@XZ
public loc_771f77
public loc_771f84
public loc_771f9c
.text segment byte public use32 'CODE'
??1CAssembler@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_771f77
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
and dword ptr [esi + 8], 0
loc_771f77:
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
je short loc_771f84
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_771f84:
push dword ptr [esi + 058h]
call near ptr _ZdlPv
pop ecx
mov ecx, dword ptr [esi + 078h]
test ecx, ecx
pop esi
je short loc_771f9c
push 1
call near ptr ??_GCFragmentInfo@D3DXShader@@QAEPAXI@Z
loc_771f9c:
ret
.text ends
end
