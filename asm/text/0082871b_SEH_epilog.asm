.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __SEH_epilog
.text segment byte public use32 'CODE'
__SEH_epilog:
mov ecx, dword ptr [ebp - 010h]
mov dword ptr fs:[0], ecx
pop ecx
pop edi
pop esi
pop ebx
leave
push ecx
ret
.text ends
end
