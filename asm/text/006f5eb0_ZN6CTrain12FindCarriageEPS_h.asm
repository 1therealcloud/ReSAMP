.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6CTrain12FindCarriageEPS_h
public loc_6f5ec0
public loc_6f5ed1
public loc_6f5ed3
.text segment byte public use32 'CODE'
_ZN6CTrain12FindCarriageEPS_h:
mov dl, byte ptr [esp + 8]
mov eax, dword ptr [esp + 4]
xor cl, cl
test dl, dl
jbe short loc_6f5ed3
mov edi, edi
loc_6f5ec0:
mov eax, dword ptr [eax + 05D4h]
test eax, eax
je short loc_6f5ed1
inc cl
db 03Ah,0CAh ; cmp cl, dl
jb short loc_6f5ec0
ret
loc_6f5ed1:
xor eax, eax
loc_6f5ed3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
