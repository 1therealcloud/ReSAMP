.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d29b0
public loc_7d29d3
.text segment byte public use32 'CODE'
sub_7d29b0:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_7d29d3
mov al, byte ptr [ecx + 01E0h]
push ebx
mov bl, byte ptr [esp + 0Ch]
mov dl, al
xor dl, bl
pop ebx
and dl, 1
xor dl, al
mov byte ptr [ecx + 01E0h], dl
loc_7d29d3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
