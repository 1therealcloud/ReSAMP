.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z
public loc_785520
public loc_785524
public loc_785534
.text segment byte public use32 'CODE'
?GetInputs@CInstruction@D3DXShader@@QAEIIPAPAI@Z:
mov eax, dword ptr [ecx]
and eax, 0FFFFFFh
mov edx, eax
imul edx, dword ptr [esp + 4]
push esi
lea esi, [edx + eax*1]
cmp esi, dword ptr [ecx + 4]
jbe short loc_785524
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_785520
and dword ptr [eax], 0
loc_785520:
xor eax, eax
jmp short loc_785534
loc_785524:
mov esi, dword ptr [esp + 0Ch]
test esi, esi
je short loc_785534
mov ecx, dword ptr [ecx + 8]
lea ecx, [ecx + edx*4]
mov dword ptr [esi], ecx
loc_785534:
pop esi
ret 8
.text ends
end
