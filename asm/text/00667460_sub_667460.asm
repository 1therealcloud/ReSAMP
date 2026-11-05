.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gta_empty_string:byte
public _sub_667460
public loc_66747b
.text segment byte public use32 'CODE'
_sub_667460:
push esi
push edi
mov esi, ecx
mov edi, offset gta_empty_string
mov ecx, 1
xor eax, eax
repe cmpsb
pop edi
pop esi
je short loc_66747b
sbb eax, eax
sbb eax, -1
loc_66747b:
xor ecx, ecx
test eax, eax
sete cl
mov al, cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
