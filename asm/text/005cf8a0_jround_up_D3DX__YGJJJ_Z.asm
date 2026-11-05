.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jround_up@D3DX@@YGJJJ@Z
.text segment byte public use32 'CODE'
?jround_up@D3DX@@YGJJJ@Z:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
lea ecx, [eax + esi*1 - 1]
mov eax, ecx
cdq
idiv esi
mov eax, ecx
pop esi
sub eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
