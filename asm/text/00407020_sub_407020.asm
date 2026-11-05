.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_407020
public loc_407037
.text segment byte public use32 'CODE'
_sub_407020:
mov al, byte ptr [ecx + 02Fh]
mov edx, dword ptr [esp + 4]
movzx ecx, al
cmp ecx, edx
je short loc_407037
cmp al, 0Dh
je short loc_407037
xor al, al
ret 4
loc_407037:
mov al, 1
ret 4
db 090h,090h,090h,090h
.text ends
end
