.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetWarningCount@CTErrors@D3DXShader@@QAEIXZ
.text segment byte public use32 'CODE'
?GetWarningCount@CTErrors@D3DXShader@@QAEIXZ:
mov eax, dword ptr [ecx + 0Ch]
ret
.text ends
end
