.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern dummy_5D5B30:near
public _ZN14CCarFXRenderer23CustomCarPipeClumpSetupEP7RpClump
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer23CustomCarPipeClumpSetupEP7RpClump:
push esi
mov esi, dword ptr [esp + 8]
push 0
push offset dummy_5D5B30
push esi
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
