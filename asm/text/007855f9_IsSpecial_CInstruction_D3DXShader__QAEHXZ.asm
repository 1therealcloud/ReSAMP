.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
.text segment byte public use32 'CODE'
?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:
mov eax, dword ptr [ecx]
and eax, 0F0000000h
cmp eax, 030000000h
sbb eax, eax
inc eax
ret
.text ends
end
