.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5160
public loc_7d5189
.text segment byte public use32 'CODE'
sub_7d5160:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d5189
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d5189
test byte ptr [eax + 8], 040h
je short loc_7d5189
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d5189
mov eax, dword ptr [eax + 07Ch]
mov dword ptr [ecx], eax
mov eax, 040h
ret
loc_7d5189:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
