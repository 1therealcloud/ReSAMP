.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d21f0
public loc_7d2210
.text segment byte public use32 'CODE'
sub_7d21f0:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d2210
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d2210
mov cl, byte ptr [esp + 0Ch]
mov byte ptr [eax + 02Ch], cl
mov ecx, dword ptr [eax + 8]
or ch, 8
mov dword ptr [eax + 8], ecx
loc_7d2210:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
