.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint:
mov edx, dword ptr [esp + 4]
movzx eax, byte ptr [edx + 023h]
lea eax, [eax + eax*2]
mov eax, dword ptr [ecx + eax*4 + 094h]
and eax, 7
push esi
lea esi, [eax + eax*2]
movzx eax, byte ptr [edx + 020h]
lea edx, [eax + eax*2]
mov eax, dword ptr [ecx + edx*4 + 094h]
and eax, 7
lea edx, [eax + esi*2]
pop esi
fld dword ptr [ecx + edx*4]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
