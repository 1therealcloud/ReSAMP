.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _fprintf:near
extern aS_0:byte
extern unk_8e2c70:byte
public ?output_message@D3DX@@YGXPAUjpeg_common_struct@1@@Z
.text segment byte public use32 'CODE'
?output_message@D3DX@@YGXPAUjpeg_common_struct@1@@Z:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
sub esp, 0C8h
db 08Dh,054h,024h,00h ; lea edx, [esp]
push edx
push eax
call dword ptr [ecx + 0Ch]
lea eax, [esp + 8]
push eax
push offset aS_0
push offset unk_8e2c70
call near ptr _fprintf
add esp, 0DCh
ret
.text ends
end
