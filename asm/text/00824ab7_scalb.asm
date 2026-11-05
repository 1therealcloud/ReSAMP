.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ldexp:near
public __scalb
.text segment byte public use32 'CODE'
__scalb:
push dword ptr [esp + 0Ch]
fld qword ptr [esp + 8]
push ecx
push ecx
fstp qword ptr [esp]
call near ptr _ldexp
add esp, 0Ch
ret
.text ends
end
