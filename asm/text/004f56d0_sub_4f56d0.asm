.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f56d0
public loc_4f56f7
.text segment byte public use32 'CODE'
sub_4f56d0:
movsx eax, word ptr [esp + 4]
fld dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 0D8h]
mov ecx, dword ptr [ecx + eax*8 + 0E8h]
test ecx, ecx
je short loc_4f56f7
mov edx, dword ptr [esp + 8]
fstp dword ptr [ecx + 014h]
mov dword ptr [ecx + 01Ch], edx
ret 0Ch
loc_4f56f7:
fstp st(0)
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
