.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5e5320
public loc_5e5340
public loc_5e5349
public loc_5e5379
.text segment byte public use32 'CODE'
sub_5e5320:
mov eax, dword ptr [ecx + 046Ch]
test ah, 6
jne short loc_5e5340
mov edx, dword ptr [ecx + 0530h]
cmp edx, 036h
je short loc_5e5340
cmp edx, 037h
je short loc_5e5340
cmp edx, 03Fh
jne short loc_5e5349
loc_5e5340:
cmp dword ptr [ecx + 0530h], 037h
jne short loc_5e5379
loc_5e5349:
or eax, 02000h
xor edx, edx
mov dword ptr [ecx + 046Ch], eax
mov eax, dword ptr [ecx + 0470h]
and eax, 07FFFFFEFh
mov dword ptr [ecx + 0530h], edx
mov dword ptr [ecx + 0534h], edx
mov dword ptr [ecx + 0470h], eax
mov dword ptr [ecx + 0128h], edx
loc_5e5379:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
