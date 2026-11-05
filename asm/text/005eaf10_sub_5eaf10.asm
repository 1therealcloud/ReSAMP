.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eaf10
public loc_5eaf1b
public loc_5eaf23
public loc_5eaf3d
.text segment byte public use32 'CODE'
sub_5eaf10:
mov eax, dword ptr [ecx + 020h]
test eax, eax
jne short loc_5eaf1b
xor edx, edx
jmp short loc_5eaf23
loc_5eaf1b:
mov edx, dword ptr [ecx + 024h]
sub edx, eax
sar edx, 2
loc_5eaf23:
push esi
mov esi, dword ptr [ecx + 010h]
test esi, esi
jne short loc_5eaf3d
mov esi, dword ptr [ecx + 03Ch]
xor eax, eax
mov eax, edx
xor edx, edx
cmp eax, esi
setl dl
mov al, dl
pop esi
ret
loc_5eaf3d:
mov eax, dword ptr [ecx + 014h]
sub eax, esi
mov esi, dword ptr [ecx + 03Ch]
sar eax, 2
add eax, edx
xor edx, edx
cmp eax, esi
setl dl
mov al, dl
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
