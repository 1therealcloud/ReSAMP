.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __filbuf:near
public __inc
public loc_8290a2
.text segment byte public use32 'CODE'
__inc:
dec dword ptr [edx + 4]
js short loc_8290a2
mov ecx, dword ptr [edx]
movzx eax, byte ptr [ecx]
inc ecx
mov dword ptr [edx], ecx
ret
loc_8290a2:
push edx
call near ptr __filbuf
pop ecx
ret
.text ends
end
