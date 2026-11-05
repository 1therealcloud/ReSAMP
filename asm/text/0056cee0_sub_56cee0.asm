.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_56cee0
public loc_56cef0
public loc_56cf10
.text segment byte public use32 'CODE'
sub_56cee0:
push esi
push edi
xor eax, eax
mov esi, ecx
mov edi, 010h
jmp short loc_56cef0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_56cef0:
mov ecx, esi
mov edx, dword ptr [ecx]
add esi, 8
test edx, edx
je short loc_56cf10
cmp byte ptr [ecx + 4], 0
jne short loc_56cf10
cmp byte ptr [ecx + 5], 0
jne short loc_56cf10
mov ecx, dword ptr [edx + 040h]
test ch, 1
jne short loc_56cf10
inc eax
loc_56cf10:
dec edi
jne short loc_56cef0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
