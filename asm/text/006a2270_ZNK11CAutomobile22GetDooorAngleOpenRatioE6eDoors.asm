.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK5CDoor17GetAngleOpenRatioEv:near
public _ZNK11CAutomobile22GetDooorAngleOpenRatioE6eDoors
.text segment byte public use32 'CODE'
_ZNK11CAutomobile22GetDooorAngleOpenRatioE6eDoors:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2 + 0B7h]
lea ecx, [ecx + eax*8]
call near ptr _ZNK5CDoor17GetAngleOpenRatioEv
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
