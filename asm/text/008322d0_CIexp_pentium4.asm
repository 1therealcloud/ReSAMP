.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern start:near
public __CIexp_pentium4
.text segment byte public use32 'CODE'
__CIexp_pentium4:
push ebp
mov ebp, esp
sub esp, 8
and esp, 0FFFFFFF0h
fstp qword ptr [esp]
movq xmm0, qword ptr [esp]
call near ptr start
leave
ret
.text ends
end
