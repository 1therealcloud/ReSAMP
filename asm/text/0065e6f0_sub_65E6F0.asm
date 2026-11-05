.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_65E6F0
public loc_65e707
public loc_65e70c
.text segment byte public use32 'CODE'
_sub_65E6F0:
mov eax, dword ptr [esp + 4]
movsx eax, word ptr [eax + 022h]
sub eax, 067h
je short loc_65e707
sub eax, 2
mov eax, 012Bh
jne short loc_65e70c
loc_65e707:
mov eax, 012Dh
loc_65e70c:
ret
db 090h,090h,090h
.text ends
end
