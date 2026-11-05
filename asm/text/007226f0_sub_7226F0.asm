.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RemoveRefsCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
public _sub_7226F0
.text segment byte public use32 'CODE'
_sub_7226F0:
mov eax, dword ptr [esp + 4]
push 0
push offset _Z12RemoveRefsCBP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
