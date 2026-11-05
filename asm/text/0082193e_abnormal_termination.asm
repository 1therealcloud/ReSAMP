.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unwind_handler:near
public __abnormal_termination
public loc_821960
.text segment byte public use32 'CODE'
__abnormal_termination:
xor eax, eax
mov ecx, dword ptr fs:[0]
cmp dword ptr [ecx + 4], offset __unwind_handler
jne short loc_821960
mov edx, dword ptr [ecx + 0Ch]
mov edx, dword ptr [edx + 0Ch]
cmp dword ptr [ecx + 8], edx
jne short loc_821960
mov eax, 1
loc_821960:
ret
.text ends
end
