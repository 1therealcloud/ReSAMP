.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?SetWarningLevel@CTErrors@D3DXShader@@QAEJI@Z
public loc_76e45c
public loc_76e461
.text segment byte public use32 'CODE'
?SetWarningLevel@CTErrors@D3DXShader@@QAEJI@Z:
mov eax, dword ptr [esp + 4]
cmp eax, 4
jbe short loc_76e45c
mov eax, 080004005h
jmp short loc_76e461
loc_76e45c:
mov dword ptr [ecx + 010h], eax
xor eax, eax
loc_76e461:
ret 4
.text ends
end
