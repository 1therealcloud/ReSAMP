.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z
public loc_7850c9
public loc_7850cb
.text segment byte public use32 'CODE'
?GetPool@CBaseProgram@D3DXShader@@QAEPAVCPool@2@I@Z:
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr [ecx + 4]
jae short loc_7850c9
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [ecx + eax*4]
jmp short loc_7850cb
loc_7850c9:
xor eax, eax
loc_7850cb:
ret 4
.text ends
end
