.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e30a0:byte
extern unk_c9ac00:byte
extern unknown_libname_121:near
extern unknown_libname_84:near
public unknown_libname_37
public loc_825de6
public loc_825df3
public loc_825df8
.text segment byte public use32 'CODE'
unknown_libname_37:
mov edx, offset unk_8e30a0
jmp near ptr unknown_libname_84
fxch st(1)
loc_825de6:
cmp dword ptr ds:[unk_c9ac00], 1
je short loc_825df3
fprem
jmp short loc_825df8
loc_825df3:
call near ptr unknown_libname_121
loc_825df8:
wait
fnstsw ax
wait
sahf
jp short loc_825de6
fstp st(1)
ret
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
