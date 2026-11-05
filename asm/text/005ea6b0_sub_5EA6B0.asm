.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA6B0
.text segment byte public use32 'CODE'
_sub_5EA6B0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 4]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
ret 4
.text ends
end
