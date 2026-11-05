.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d26d0:byte
extern unk_8d2bd0:byte
public sub_617050
public loc_617060
public loc_617076
.text segment byte public use32 'CODE'
sub_617050:
mov edx, dword ptr [esp + 4]
xor eax, eax
mov ecx, offset unk_8d26d0
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_617060:
movsx esi, word ptr [ecx]
cmp edx, esi
je short loc_617076
add ecx, 028h
inc eax
cmp ecx, offset unk_8d2bd0
jl short loc_617060
or eax, 0FFFFFFFFh
loc_617076:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
