.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_56CE00
public loc_56ce22
.text segment byte public use32 'CODE'
_sub_56CE00:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_56ce22
mov dl, byte ptr [ecx + 4]
test dl, dl
jne short loc_56ce22
mov dl, byte ptr [ecx + 5]
test dl, dl
jne short loc_56ce22
mov ecx, dword ptr [eax + 040h]
test ch, 1
jne short loc_56ce22
mov eax, 1
ret
loc_56ce22:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
