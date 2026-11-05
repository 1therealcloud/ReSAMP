.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CAEDataStream18GetCurrentPositionEv:near
public _vorbisTellCB
public loc_5025fc
.text segment byte public use32 'CODE'
_vorbisTellCB:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jne short loc_5025fc
or eax, 0FFFFFFFFh
ret
loc_5025fc:
jmp near ptr _ZN13CAEDataStream18GetCurrentPositionEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
