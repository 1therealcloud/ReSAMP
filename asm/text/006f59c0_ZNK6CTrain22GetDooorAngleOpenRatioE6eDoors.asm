.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK5CDoor17GetAngleOpenRatioEv:near
public _ZNK6CTrain22GetDooorAngleOpenRatioE6eDoors
.text segment byte public use32 'CODE'
_ZNK6CTrain22GetDooorAngleOpenRatioE6eDoors:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*8 + 05D8h]
call near ptr _ZNK5CDoor17GetAngleOpenRatioEv
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
