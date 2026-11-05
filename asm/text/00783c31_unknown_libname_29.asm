.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_29
.text segment byte public use32 'CODE'
unknown_libname_29:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
ret 8
.text ends
end
