.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats10ModifyStatEtf:near
public sub_49be70
public loc_49bec7
public loc_49bed0
public loc_49bee1
.text segment byte public use32 'CODE'
sub_49be70:
mov eax, dword ptr [esp + 4]
sub esp, 018h
cmp eax, -1
je short loc_49bee1
mov ecx, dword ptr [esp + 020h]
db 0C7h,044h,024h,00h,015h,00h,00h,00h ; mov dword ptr [esp], 0x15
mov dword ptr [esp + 4], 042h
mov dword ptr [esp + 8], 050h
mov dword ptr [esp + 0Ch], 014Fh
mov dword ptr [esp + 010h], 016h
mov dword ptr [esp + 014h], 0F5h
db 08Bh,044h,084h,00h ; mov eax, dword ptr [esp + eax*4]
cmp eax, -1
mov dword ptr [esp + 01Ch], ecx
je short loc_49bee1
cmp eax, 042h
je short loc_49bec7
cmp eax, 050h
jne short loc_49bed0
loc_49bec7:
lea ecx, [ecx + ecx*4]
shl ecx, 1
mov dword ptr [esp + 01Ch], ecx
loc_49bed0:
fild dword ptr [esp + 01Ch]
push ecx
fstp dword ptr [esp]
push eax
call near ptr _ZN6CStats10ModifyStatEtf
add esp, 8
loc_49bee1:
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
