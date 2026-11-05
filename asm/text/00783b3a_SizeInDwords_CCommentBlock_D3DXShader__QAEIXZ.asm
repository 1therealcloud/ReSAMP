.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ
.text segment byte public use32 'CODE'
?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ:
mov eax, dword ptr [ecx + 4]
add eax, 3
shr eax, 2
inc eax
inc eax
ret
.text ends
end
