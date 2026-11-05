.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CSurfaceData__isAudMetal
.text segment byte public use32 'CODE'
_CSurfaceData__isAudMetal:
mov eax, dword ptr [esp + 4]
lea eax, [eax + eax*2]
movzx eax, byte ptr [ecx + eax*4 + 09Ah]
and eax, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
