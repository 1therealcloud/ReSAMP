.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_463490
public loc_4634a2
.text segment byte public use32 'CODE'
dummy_463490:
mov al, byte ptr [ecx + 02Ah]
cmp al, 039h
je short loc_4634a2
cmp al, 03Ah
je short loc_4634a2
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 02Ah], al
loc_4634a2:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
