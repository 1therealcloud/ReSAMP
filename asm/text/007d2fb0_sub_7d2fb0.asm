.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnknownFreerParamete:byte
extern sub_7d3510:near
public sub_7d2fb0
public loc_7d2fdc
public loc_7d2ff6
public loc_7d3004
.text segment byte public use32 'CODE'
sub_7d2fb0:
mov edx, dword ptr [esp + 4]
test edx, edx
je short loc_7d3004
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d3004
mov ecx, dword ptr [esp + 0Ch]
cmp ecx, 1
jne short loc_7d2fdc
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [eax + 0B8h]
or edx, ecx
mov dword ptr [eax + 0B8h], edx
ret
loc_7d2fdc:
cmp ecx, 2
jne short loc_7d2ff6
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 0B8h]
not edx
and ecx, edx
mov dword ptr [eax + 0B8h], ecx
ret
loc_7d2ff6:
push offset aUnknownFreerParamete
push edx
call near ptr sub_7d3510
add esp, 8
loc_7d3004:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
