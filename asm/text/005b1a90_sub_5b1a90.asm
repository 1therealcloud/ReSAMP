.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CCarFXRenderer24CustomCarPipeAtomicSetupEP8RpAtomic:near
public sub_5b1a90
.text segment byte public use32 'CODE'
sub_5b1a90:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _ZN14CCarFXRenderer24CustomCarPipeAtomicSetupEP8RpAtomic
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
