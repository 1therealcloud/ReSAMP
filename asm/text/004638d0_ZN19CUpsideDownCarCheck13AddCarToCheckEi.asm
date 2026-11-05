.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CUpsideDownCarCheck13AddCarToCheckEi
public loc_4638d2
public loc_4638e5
public loc_4638fe
public loc_46390d
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck13AddCarToCheckEi:
xor eax, eax
loc_4638d2:
movzx edx, ax
cmp dword ptr [ecx + edx*8], 0
jl short loc_4638e5
inc eax
cmp ax, 6
jb short loc_4638d2
ret 4
loc_4638e5:
cmp ax, 6
jae short loc_4638fe
movzx eax, ax
lea eax, [ecx + eax*8]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], 0
loc_4638fe:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
loc_46390d:
db 090h,090h,090h
.text ends
end
