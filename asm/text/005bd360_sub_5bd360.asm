.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5bd360
public loc_5bd36d
public loc_5bd374
public loc_5bd37b
public loc_5bd382
public loc_5bd38f
public loc_5bd399
.text segment byte public use32 'CODE'
sub_5bd360:
mov eax, dword ptr [esp + 4]
mov al, byte ptr [eax]
cmp al, 048h
jne short loc_5bd36d
xor al, al
ret
loc_5bd36d:
cmp al, 04Ch
jne short loc_5bd374
mov al, 1
ret
loc_5bd374:
cmp al, 047h
jne short loc_5bd37b
mov al, 2
ret
loc_5bd37b:
cmp al, 042h
jne short loc_5bd382
mov al, 3
ret
loc_5bd382:
movzx eax, al
cmp eax, 0484Ch
jne short loc_5bd38f
mov al, 4
ret
loc_5bd38f:
cmp eax, 04C4Ch
jne short loc_5bd399
mov al, 5
ret
loc_5bd399:
cmp eax, 0474Ch
setne al
add al, 6
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
