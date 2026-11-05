.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A0460
.text segment byte public use32 'CODE'
_sub_6A0460:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 010h]
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4]
ret 4
.text ends
end
