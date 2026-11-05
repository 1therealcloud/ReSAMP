.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
public loc_76e3d1
.text segment byte public use32 'CODE'
?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:
mov eax, dword ptr [esp + 4]
push esi
add eax, 4
push eax
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76e3d1
mov ecx, dword ptr [esi]
mov dword ptr [eax], ecx
mov dword ptr [esi], eax
add eax, 4
loc_76e3d1:
pop esi
ret 4
.text ends
end
