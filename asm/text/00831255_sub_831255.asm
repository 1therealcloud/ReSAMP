.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unknown_libname_53:near
extern unknown_libname_78:near
public sub_831255
public loc_83125a
.text segment byte public use32 'CODE'
sub_831255:
jmp near ptr unknown_libname_78
loc_83125a:
mov byte ptr [ebp - 090h], 8
call near ptr unknown_libname_53
db 0EBh,0E8h ; jmp 0x831250
.text ends
end
