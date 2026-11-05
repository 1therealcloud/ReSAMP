.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab6d0
public loc_4ab6e0
public loc_4ab6f1
.text segment byte public use32 'CODE'
sub_4ab6d0:
mov eax, dword ptr [ecx + 8]
xor edx, edx
test eax, eax
jle short loc_4ab6f1
push esi
lea esi, [ecx + 0Ch]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ab6e0:
mov eax, dword ptr [esi]
inc dword ptr [eax + 4]
mov eax, dword ptr [ecx + 8]
inc edx
add esi, 4
cmp edx, eax
jl short loc_4ab6e0
pop esi
loc_4ab6f1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
