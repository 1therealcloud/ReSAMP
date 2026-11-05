.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b76a38:byte
extern unk_b76bb8:byte
extern unk_b784f8:byte
public sub_555df0
public loc_555e00
public loc_555e0b
public loc_555e1a
.text segment byte public use32 'CODE'
sub_555df0:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
mov eax, offset unk_b76bb8
push ebx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_555e00:
mov bl, byte ptr [eax + 025h]
test bl, bl
je short loc_555e0b
cmp dword ptr [eax], edx
je short loc_555e1a
loc_555e0b:
add eax, 0328h
inc ecx
cmp eax, offset unk_b784f8
jl short loc_555e00
pop ebx
ret
loc_555e1a:
mov eax, dword ptr [esp + 0Ch]
imul ecx, ecx, 0328h
mov edx, dword ptr [esp + 010h]
add ecx, offset unk_b76a38
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
