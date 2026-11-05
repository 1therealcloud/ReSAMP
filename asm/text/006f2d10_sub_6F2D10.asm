.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6F2D10
public loc_6f2d20
.text segment byte public use32 'CODE'
_sub_6F2D10:
mov eax, ecx
xor edx, edx
mov dword ptr [eax + 0F0h], edx
mov ecx, 0Fh
nop
loc_6f2d20:
mov dword ptr [eax], 0FFFFFFFFh
mov byte ptr [eax + 4], dl
add eax, 010h
dec ecx
jne short loc_6f2d20
ret
.text ends
end
