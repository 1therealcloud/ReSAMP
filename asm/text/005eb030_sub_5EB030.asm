.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EB030
.text segment byte public use32 'CODE'
_sub_5EB030:
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 4]
lea eax, [eax + ecx*4]
ret 4
db 090h,090h,090h
.text ends
end
