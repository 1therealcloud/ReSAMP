.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CAnimBlendHierarchy_GetAnimSequence
.text segment byte public use32 'CODE'
CAnimBlendHierarchy_GetAnimSequence:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 4]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
ret 4
.text ends
end
