.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CSurfaceData__IsSWater
.text segment byte public use32 'CODE'
CSurfaceData__IsSWater:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
movzx eax, byte ptr [ecx + eax*4 + 096h]
and eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
