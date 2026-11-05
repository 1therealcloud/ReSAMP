.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5030
public loc_7d5059
.text segment byte public use32 'CODE'
sub_7d5030:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d5059
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d5059
test byte ptr [eax + 8], 1
je short loc_7d5059
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d5059
fld dword ptr [eax + 028h]
mov eax, 1
fstp qword ptr [ecx]
ret
loc_7d5059:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
