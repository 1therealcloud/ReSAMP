.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?IsTrinary@CInstruction@D3DXShader@@QAEHXZ
.text segment byte public use32 'CODE'
?IsTrinary@CInstruction@D3DXShader@@QAEHXZ:
mov eax, dword ptr [ecx]
and eax, 0F0000000h
sub eax, 050000000h
neg eax
sbb eax, eax
inc eax
ret
.text ends
end
