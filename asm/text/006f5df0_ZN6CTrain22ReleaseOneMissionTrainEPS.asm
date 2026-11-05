.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6CTrain22ReleaseOneMissionTrainEPS_
public loc_6f5e00
public loc_6f5e10
.text segment byte public use32 'CODE'
_ZN6CTrain22ReleaseOneMissionTrainEPS_:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_6f5e10
mov cl, 0DFh
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6f5e00:
and byte ptr [eax + 05B8h], cl
mov eax, dword ptr [eax + 05D4h]
test eax, eax
jne short loc_6f5e00
loc_6f5e10:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
