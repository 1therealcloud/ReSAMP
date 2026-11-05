.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FE9A0
.text segment byte public use32 'CODE'
_sub_5FE9A0:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 4]
fchs
fld dword ptr [eax]
mov eax, dword ptr [esp + 4]
fchs
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
