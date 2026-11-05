.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14SurfaceInfos_c16ProducesFootDustEj
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c16ProducesFootDustEj:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
mov eax, dword ptr [ecx + eax*4 + 094h]
shr eax, 01Eh
and eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
