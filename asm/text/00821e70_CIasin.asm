.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_821e8d:near
extern unknown_libname_67:near
extern unknown_libname_68:near
public __CIasin
.text segment byte public use32 'CODE'
__CIasin:
sub esp, 0Ch
fst qword ptr [esp]
call near ptr unknown_libname_68
call near ptr sub_821e8d
add esp, 0Ch
ret
lea edx, [esp + 4]
call near ptr unknown_libname_67
.text ends
end
