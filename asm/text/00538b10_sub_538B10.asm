.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_538B10
.text segment byte public use32 'CODE'
_sub_538B10:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 05Ch]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
ret 4
.text ends
end
