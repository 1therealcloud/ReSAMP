.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetInstruction@CBaseProgram@D3DXShader@@QAEPAVCInstruction@2@I@Z
public loc_7850f5
public loc_7850f7
.text segment byte public use32 'CODE'
?GetInstruction@CBaseProgram@D3DXShader@@QAEPAVCInstruction@2@I@Z:
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr [ecx + 0Ch]
jae short loc_7850f5
mov ecx, dword ptr [ecx + 018h]
mov eax, dword ptr [ecx + eax*4]
jmp short loc_7850f7
loc_7850f5:
xor eax, eax
loc_7850f7:
ret 4
.text ends
end
