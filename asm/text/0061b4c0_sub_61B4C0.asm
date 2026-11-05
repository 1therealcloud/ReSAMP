.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_61B4C0
public loc_61b4dc
.text segment byte public use32 'CODE'
_sub_61B4C0:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax + 022h]
sub eax, 067h
je short loc_61b4dc
sub eax, 2
je short loc_61b4dc
sub eax, 2
je short loc_61b4dc
xor al, al
ret 4
loc_61b4dc:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
