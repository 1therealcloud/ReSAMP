.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_a44854:byte
public _ZN11CTheScripts47InitialiseSpecialAnimGroupsAttachedToCharModelsEv
public loc_47473f
.text segment byte public use32 'CODE'
_ZN11CTheScripts47InitialiseSpecialAnimGroupsAttachedToCharModelsEv:
mov eax, offset unk_a44854
mov ecx, 8
or edx, 0FFFFFFFFh
lea ecx, [ecx]
loc_47473f:
mov dword ptr [eax - 4], edx
mov byte ptr [eax], 0
add eax, 014h
dec ecx
jne short loc_47473f
ret
db 07Ch,090h ; jl 0x4746de
nop
nop
.text ends
end
