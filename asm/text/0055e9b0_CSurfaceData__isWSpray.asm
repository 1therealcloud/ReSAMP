.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CSurfaceData__isWSpray
.text segment byte public use32 'CODE'
_CSurfaceData__isWSpray:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov eax, dword ptr [ecx + eax*4 + 098h]
shr eax, 6
and eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
