.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d88e0
public loc_4d8911
.text segment byte public use32 'CODE'
sub_4d88e0:
mov ax, word ptr [esp + 4]
test ax, ax
jl short loc_4d8911
mov dx, word ptr [esp + 8]
movsx eax, ax
cmp dx, word ptr [ecx + eax*2 + 090h]
jae short loc_4d8911
movzx edx, dx
add edx, eax
mov ecx, dword ptr [ecx + edx*4 + 0E64h]
test ecx, ecx
je short loc_4d8911
mov eax, dword ptr [ecx]
call dword ptr [eax + 01Ch]
loc_4d8911:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
