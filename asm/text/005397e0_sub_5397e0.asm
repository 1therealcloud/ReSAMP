.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5397e0
.text segment byte public use32 'CODE'
sub_5397e0:
movsx eax, word ptr [esp + 4]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*8 + 4]
ret 4
db 090h
.text ends
end
