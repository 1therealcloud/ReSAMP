.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4d7950:near
public sub_4d8920
public loc_4d8956
.text segment byte public use32 'CODE'
sub_4d8920:
mov ax, word ptr [esp + 4]
test ax, ax
jl short loc_4d8956
mov dx, word ptr [esp + 8]
movsx eax, ax
cmp dx, word ptr [ecx + eax*2 + 090h]
jae short loc_4d8956
movzx edx, dx
add edx, eax
mov ecx, dword ptr [ecx + edx*4 + 0E64h]
test ecx, ecx
je short loc_4d8956
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr sub_4d7950
loc_4d8956:
ret 010h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
