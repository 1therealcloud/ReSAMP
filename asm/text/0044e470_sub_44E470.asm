.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _sub_44E470
.text segment byte public use32 'CODE'
_sub_44E470:
fld dword ptr [esp + 4]
fsqrt
fdivr dword ptr ds:[fOne]
ret
db 090h,090h,090h
.text ends
end
