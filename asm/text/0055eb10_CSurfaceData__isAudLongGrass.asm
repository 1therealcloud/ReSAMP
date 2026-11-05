.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CSurfaceData__isAudLongGrass
.text segment byte public use32 'CODE'
_CSurfaceData__isAudLongGrass:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov eax, dword ptr [ecx + eax*4 + 098h]
shr eax, 011h
and eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
