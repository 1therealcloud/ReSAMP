.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __get_exp
.text segment byte public use32 'CODE'
__get_exp:
mov eax, dword ptr [esp + 0Ah]
shr eax, 4
and eax, 0FFFF07FFh
sub eax, 03FEh
movsx eax, ax
ret
.text ends
end
