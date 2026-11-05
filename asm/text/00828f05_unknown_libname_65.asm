.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public unknown_libname_65
.text segment byte public use32 'CODE'
unknown_libname_65:
mov edx, dword ptr [esp + 4]
and edx, 0300h
or edx, 07Fh
mov word ptr [esp + 6], dx
fldcw word ptr [esp + 6]
ret
.text ends
end
