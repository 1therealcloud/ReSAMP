.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPlayerPed14AnnoyPlayerPedEb
public loc_60a04d
public loc_60a055
public loc_60a065
.text segment byte public use32 'CODE'
_ZN10CPlayerPed14AnnoyPlayerPedEb:
mov ecx, dword ptr [ecx + 059Ch]
mov al, byte ptr [ecx + 025h]
cmp al, 034h
jge short loc_60a055
loc_60a04d:
inc al
mov byte ptr [ecx + 025h], al
ret 4
loc_60a055:
mov dl, byte ptr [esp + 4]
test dl, dl
je short loc_60a065
cmp al, 037h
jl short loc_60a04d
mov byte ptr [ecx + 025h], 02Eh
loc_60a065:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
