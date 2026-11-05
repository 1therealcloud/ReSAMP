.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ
.text segment byte public use32 'CODE'
?GetErrorCount@CTErrors@D3DXShader@@QAEIXZ:
mov eax, dword ptr [ecx + 8]
ret
.text ends
end
