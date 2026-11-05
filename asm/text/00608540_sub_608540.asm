.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0b1f0:byte
extern unk_c0bbf0:byte
public sub_608540
public loc_608550
public loc_608563
public loc_608571
.text segment byte public use32 'CODE'
sub_608540:
or edx, 0FFFFFFFFh
xor eax, eax
mov ecx, offset unk_c0b1f0
push esi
jmp short loc_608550
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_608550:
mov esi, dword ptr [ecx - 4]
test esi, esi
jne short loc_608563
cmp dword ptr [ecx], 0
jne short loc_608563
mov esi, dword ptr [ecx + 4]
test esi, esi
je short loc_608571
loc_608563:
add ecx, 014h
inc eax
cmp ecx, offset unk_c0bbf0
jl short loc_608550
mov eax, edx
loc_608571:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
