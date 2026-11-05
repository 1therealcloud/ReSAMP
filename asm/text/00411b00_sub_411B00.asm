.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411B00
.text segment byte public use32 'CODE'
_sub_411B00:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 8]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*4]
ret 4
.text ends
end
