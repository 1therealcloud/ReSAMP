.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6fa670
public loc_6fa689
public loc_6fa68f
public loc_6fa695
.text segment byte public use32 'CODE'
sub_6fa670:
mov eax, dword ptr [esp + 4]
shr eax, 2
and eax, 3
dec eax
je short loc_6fa695
dec eax
je short loc_6fa68f
dec eax
je short loc_6fa689
mov eax, 010h
ret
loc_6fa689:
mov eax, 8
ret
loc_6fa68f:
mov eax, 4
ret
loc_6fa695:
mov eax, 2
ret
db 090h,090h,090h,090h,090h
.text ends
end
