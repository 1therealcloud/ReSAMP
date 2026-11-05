.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
public _sub_655540
.text segment byte public use32 'CODE'
_sub_655540:
fld dword ptr [ecx + 010h]
push 0
fchs
push 0
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [ecx + 0Ch]
fchs
fstp dword ptr [esp]
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
