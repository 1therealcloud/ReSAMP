.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __pow_pentium4:near
public __CIpow_pentium4
.text segment byte public use32 'CODE'
__CIpow_pentium4:
push ebp
mov ebp, esp
sub esp, 010h
and esp, 0FFFFFFF0h
fxch st(1)
fstp qword ptr [esp]
fstp qword ptr [esp + 8]
call near ptr __pow_pentium4
leave
ret
.text ends
end
