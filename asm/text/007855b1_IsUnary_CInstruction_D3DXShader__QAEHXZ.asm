.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?IsUnary@CInstruction@D3DXShader@@QAEHXZ
.text segment byte public use32 'CODE'
?IsUnary@CInstruction@D3DXShader@@QAEHXZ:
mov eax, dword ptr [ecx]
and eax, 0F0000000h
sub eax, 010000000h
neg eax
sbb eax, eax
inc eax
ret
.text ends
end
