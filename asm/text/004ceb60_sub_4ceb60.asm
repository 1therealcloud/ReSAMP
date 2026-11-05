.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ceb60
.text segment byte public use32 'CODE'
sub_4ceb60:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 010h]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*8]
ret 4
.text ends
end
