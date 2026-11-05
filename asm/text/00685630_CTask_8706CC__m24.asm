.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_685000:near
public CTask_8706CC__m24
public loc_68563c
public loc_685663
.text segment byte public use32 'CODE'
CTask_8706CC__m24:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_68563c
xor eax, eax
ret 4
loc_68563c:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je short loc_685663
mov edx, dword ptr [eax + 058Ch]
test edx, edx
je short loc_685663
push eax
push 02C0h
call near ptr sub_685000
ret 4
loc_685663:
push eax
push 038Bh
call near ptr sub_685000
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
