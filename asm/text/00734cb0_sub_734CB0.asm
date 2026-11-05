.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _sub_734C60:near
public _sub_734CB0
.text segment byte public use32 'CODE'
_sub_734CB0:
push ecx
mov ecx, dword ptr [esp + 8]
lea eax, [esp + 3]
push eax
push offset _sub_734C60
push ecx
mov byte ptr [esp + 0Fh], 1
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov al, byte ptr [esp + 0Fh]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
