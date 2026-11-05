.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d5028:near
public sub_7d4f80
public loc_7d4fb2
public loc_7d4fc2
public loc_7d4fd2
public loc_7d4fe2
public loc_7d4ff2
public loc_7d5002
public loc_7d5012
.text segment byte public use32 'CODE'
sub_7d4f80:
mov eax, dword ptr [esp + 4]
test eax, eax
je near ptr sub_7d5028
mov eax, dword ptr [esp + 8]
test eax, eax
je near ptr sub_7d5028
test byte ptr [eax + 8], 4
je near ptr sub_7d5028
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d4fb2
mov edx, dword ptr [eax + 0100h]
mov dword ptr [ecx], edx
loc_7d4fb2:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7d4fc2
mov edx, dword ptr [eax + 0104h]
mov dword ptr [ecx], edx
loc_7d4fc2:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je short loc_7d4fd2
mov edx, dword ptr [eax + 0108h]
mov dword ptr [ecx], edx
loc_7d4fd2:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_7d4fe2
mov edx, dword ptr [eax + 010Ch]
mov dword ptr [ecx], edx
loc_7d4fe2:
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je short loc_7d4ff2
mov edx, dword ptr [eax + 0110h]
mov dword ptr [ecx], edx
loc_7d4ff2:
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je short loc_7d5002
mov edx, dword ptr [eax + 0114h]
mov dword ptr [ecx], edx
loc_7d5002:
mov ecx, dword ptr [esp + 024h]
test ecx, ecx
je short loc_7d5012
mov edx, dword ptr [eax + 0118h]
mov dword ptr [ecx], edx
loc_7d5012:
mov ecx, dword ptr [esp + 028h]
test ecx, ecx
db 074h,08h ; je 0x7d5022
mov eax, dword ptr [eax + 011Ch]
mov dword ptr [ecx], eax
.text ends
end
