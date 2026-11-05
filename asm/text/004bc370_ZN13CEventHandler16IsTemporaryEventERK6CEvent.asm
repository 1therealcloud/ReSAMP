.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13CEventHandler16IsTemporaryEventERK6CEvent
public loc_4bc3d1
.text segment byte public use32 'CODE'
_ZN13CEventHandler16IsTemporaryEventERK6CEvent:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
cmp eax, 1
je short loc_4bc3d1
cmp eax, 2
je short loc_4bc3d1
cmp eax, 3
je short loc_4bc3d1
cmp eax, 4
je short loc_4bc3d1
cmp eax, 5
je short loc_4bc3d1
cmp eax, 6
je short loc_4bc3d1
cmp eax, 021h
je short loc_4bc3d1
cmp eax, 038h
je short loc_4bc3d1
cmp eax, 03Ch
je short loc_4bc3d1
cmp eax, 02Ch
je short loc_4bc3d1
cmp eax, 0Dh
je short loc_4bc3d1
cmp eax, 02Eh
je short loc_4bc3d1
cmp eax, 043h
je short loc_4bc3d1
cmp eax, 05Dh
je short loc_4bc3d1
cmp eax, 0Ch
je short loc_4bc3d1
cmp eax, 04Ah
je short loc_4bc3d1
cmp eax, 03Bh
je short loc_4bc3d1
xor eax, eax
ret
loc_4bc3d1:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
