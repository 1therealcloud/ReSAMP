.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_106:near
public unknown_libname_119
.text segment byte public use32 'CODE'
unknown_libname_119:
push eax
sub esp, 02Ch
fstp tbyte ptr [esp + 0Ch]
fstp tbyte ptr [esp]
call near ptr unknown_libname_106
add esp, 02Ch
pop eax
ret
.text ends
end
