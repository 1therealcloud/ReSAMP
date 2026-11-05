.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwSListGetEnd
.text segment byte public use32 'CODE'
__rwSListGetEnd:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx]
imul eax, dword ptr [ecx + 4]
add eax, edx
ret
.text ends
end
