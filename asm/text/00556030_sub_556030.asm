.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_556030
public loc_556058
.text segment byte public use32 'CODE'
sub_556030:
mov eax, dword ptr [ecx + 0318h]
test eax, eax
je short loc_556058
and dword ptr [eax + 040h], 0FDFFFFFFh
mov eax, dword ptr [ecx + 0318h]
and dword ptr [eax + 040h], 07FFFFFFFh
mov dword ptr [ecx + 0318h], 0
loc_556058:
mov eax, dword ptr [ecx + 0314h]
or dword ptr [eax + 01Ch], 1
mov byte ptr [ecx + 0326h], 03Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
