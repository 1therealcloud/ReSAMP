.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5500
public loc_7d552b
.text segment byte public use32 'CODE'
sub_7d5500:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d552b
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d552b
mov ecx, dword ptr [eax + 8]
test ch, 2
je short loc_7d552b
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d552b
add eax, 03Ch
mov dword ptr [ecx], eax
mov eax, 0200h
ret
loc_7d552b:
xor eax, eax
ret
db 090h,090h
.text ends
end
