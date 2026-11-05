.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jdiv_round_up@D3DX@@YGJJJ@Z
.text segment byte public use32 'CODE'
?jdiv_round_up@D3DX@@YGJJJ@Z:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
lea eax, [eax + ecx*1 - 1]
cdq
idiv ecx
ret
.text ends
end
