.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z
public loc_7850df
public loc_7850e1
.text segment byte public use32 'CODE'
?GetArgument@CBaseProgram@D3DXShader@@QAEPAVCArgument@2@I@Z:
mov eax, dword ptr [esp + 4]
cmp eax, dword ptr [ecx + 8]
jae short loc_7850df
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [ecx + eax*4]
jmp short loc_7850e1
loc_7850df:
xor eax, eax
loc_7850e1:
ret 4
.text ends
end
