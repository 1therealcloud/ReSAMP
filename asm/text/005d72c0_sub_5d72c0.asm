.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern sub_5d72a0:near
public sub_5d72c0
.text segment byte public use32 'CODE'
sub_5d72c0:
mov ecx, dword ptr [esp + 4]
lea eax, [esp + 8]
push eax
push offset sub_5d72a0
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
