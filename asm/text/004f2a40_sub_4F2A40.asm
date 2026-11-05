.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F2A40
public loc_4f2a5b
public loc_4f2a76
.text segment byte public use32 'CODE'
_sub_4F2A40:
mov eax, dword ptr [ecx + 0A0h]
test eax, eax
je short loc_4f2a5b
mov dl, byte ptr [ecx + 098h]
test dl, dl
je short loc_4f2a5b
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 014h], edx
loc_4f2a5b:
mov eax, dword ptr [ecx + 0A4h]
test eax, eax
je short loc_4f2a76
mov dl, byte ptr [ecx + 098h]
test dl, dl
jne short loc_4f2a76
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 014h], ecx
loc_4f2a76:
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
