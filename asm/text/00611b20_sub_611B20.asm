.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CClock18ms_nGameClockHoursE:byte
public _sub_611B20
public loc_611b3a
public loc_611b51
.text segment byte public use32 'CODE'
_sub_611B20:
mov eax, dword ptr [esp + 4]
mov al, byte ptr [eax + 034h]
test al, al
je short loc_611b3a
cmp al, 1
je short loc_611b3a
cmp al, 2
je short loc_611b3a
cmp al, 8
je short loc_611b3a
mov al, 1
ret
loc_611b3a:
movzx eax, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
cmp eax, 8
jle short loc_611b51
cmp eax, 014h
jge short loc_611b51
mov eax, 1
ret
loc_611b51:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
