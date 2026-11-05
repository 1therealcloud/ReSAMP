.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_667890
.text segment byte public use32 'CODE'
_sub_667890:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2 + 051h]
lea eax, [ecx + eax*4]
ret 4
db 090h,090h
.text ends
end
