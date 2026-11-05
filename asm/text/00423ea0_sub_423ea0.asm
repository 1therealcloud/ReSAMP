.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern apCarsToKeep:byte
public sub_423ea0
public loc_423eb0
public loc_423ec6
.text segment byte public use32 'CODE'
sub_423ea0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
jmp short loc_423eb0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_423eb0:
movsx edx, ax
cmp dword ptr [edx*4 + apCarsToKeep], ecx
je short loc_423ec6
inc eax
db 066h,03Dh,02h,00h ; cmp ax, 2
jl short loc_423eb0
xor al, al
ret
loc_423ec6:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
