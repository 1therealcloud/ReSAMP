.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CText26GetNameOfLoadedMissionTextEPc
public loc_69fbe0
.text segment byte public use32 'CODE'
_ZN5CText26GetNameOfLoadedMissionTextEPc:
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 024h]
sub edx, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_69fbe0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_69fbe0
ret 4
db 090h,090h,090h
.text ends
end
