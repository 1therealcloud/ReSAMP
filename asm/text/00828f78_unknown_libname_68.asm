.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_68
public loc_828f89
.text segment byte public use32 'CODE'
unknown_libname_68:
mov eax, dword ptr [esp + 8]
and eax, 07FF00000h
cmp eax, 07FF00000h
je short loc_828f89
ret
loc_828f89:
mov eax, dword ptr [esp + 8]
ret
.text ends
end
