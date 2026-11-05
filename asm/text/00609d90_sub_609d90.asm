.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_609d90
public loc_609dbb
public loc_609dbe
.text segment byte public use32 'CODE'
sub_609d90:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_609dbb
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_609dbe
cmp dword ptr [eax + 0590h], 9
je short loc_609dbb
test byte ptr [eax + 042Dh], 4
je short loc_609dbe
loc_609dbb:
mov al, 1
ret
loc_609dbe:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
