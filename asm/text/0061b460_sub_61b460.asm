.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_61b460
public loc_61b477
public loc_61b484
public loc_61b491
public loc_61b49e
.text segment byte public use32 'CODE'
sub_61b460:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 0598h]
cmp eax, 7
jne short loc_61b477
mov eax, 0140h
ret 4
loc_61b477:
cmp eax, 8
jne short loc_61b484
mov eax, 0141h
ret 4
loc_61b484:
cmp eax, 9
jne short loc_61b491
mov eax, 0142h
ret 4
loc_61b491:
cmp eax, 0Bh
jne short loc_61b49e
mov eax, 0144h
ret 4
loc_61b49e:
xor ecx, ecx
cmp eax, 0Eh
setne cl
dec ecx
and ecx, 0144h
dec ecx
mov eax, ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
