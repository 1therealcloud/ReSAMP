.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5390
public loc_7d53e6
.text segment byte public use32 'CODE'
sub_7d5390:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d53e6
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d53e6
mov ecx, dword ptr [eax + 8]
test ch, 040h
je short loc_7d53e6
mov edx, dword ptr [esp + 0Ch]
xor ecx, ecx
mov cl, byte ptr [eax + 0DCh]
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [eax + 0E0h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 0E4h]
mov dword ptr [ecx + 4], edx
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [eax + 0E8h]
mov dword ptr [ecx], edx
mov eax, dword ptr [eax + 0ECh]
mov dword ptr [ecx + 4], eax
mov eax, 04000h
ret
loc_7d53e6:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
