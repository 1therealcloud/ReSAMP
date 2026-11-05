.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F4C20
.text segment byte public use32 'CODE'
_sub_4F4C20:
movzx eax, byte ptr [esp + 4]
lea eax, [eax + eax*2]
fld dword ptr [ecx + eax*4 + 8]
ret 4
db 090h
.text ends
end
