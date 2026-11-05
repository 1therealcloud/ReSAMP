.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public ?Begin@CPreProcessor@D3DXShader@@QAEJK@Z
public loc_76ba02
public loc_76ba04
public loc_76ba0f
public loc_76ba20
.text segment byte public use32 'CODE'
?Begin@CPreProcessor@D3DXShader@@QAEJK@Z:
push esi
push 0Ch
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
mov ecx, dword ptr [esp + 8]
je short loc_76ba02
and dword ptr [eax + 4], 0
mov dword ptr [eax], ecx
mov dword ptr [eax + 8], 1
jmp short loc_76ba04
loc_76ba02:
xor eax, eax
loc_76ba04:
test eax, eax
jne short loc_76ba0f
mov eax, 08007000Eh
jmp short loc_76ba20
loc_76ba0f:
mov edx, dword ptr [esi + 048h]
mov dword ptr [eax + 4], edx
mov dword ptr [esi + 048h], eax
mov dword ptr [esi + 080h], ecx
xor eax, eax
loc_76ba20:
pop esi
ret 4
.text ends
end
