.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5090
public loc_7d50bd
.text segment byte public use32 'CODE'
sub_7d5090:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d50bd
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d50bd
mov ecx, dword ptr [eax + 8]
test ch, 8
je short loc_7d50bd
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d50bd
xor edx, edx
mov dl, byte ptr [eax + 02Ch]
mov eax, 0800h
mov dword ptr [ecx], edx
ret
loc_7d50bd:
xor eax, eax
ret
.text ends
end
