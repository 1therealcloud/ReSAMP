.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __set_exp:near
public __add_exp
.text segment byte public use32 'CODE'
__add_exp:
mov eax, dword ptr [esp + 0Ah]
fld qword ptr [esp + 4]
mov ecx, dword ptr [esp + 0Ch]
shr eax, 4
and eax, 07FFh
lea eax, [eax + ecx*1 - 03FEh]
push eax
push ecx
push ecx
fstp qword ptr [esp]
call near ptr __set_exp
add esp, 0Ch
ret
.text ends
end
