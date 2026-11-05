.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82239d:near
extern unknown_libname_68:near
public __CIacos
.text segment byte public use32 'CODE'
__CIacos:
sub esp, 0Ch
fst qword ptr [esp]
call near ptr unknown_libname_68
call near ptr sub_82239d
add esp, 0Ch
ret
.text ends
end
