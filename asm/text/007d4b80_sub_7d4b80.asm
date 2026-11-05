.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d4b80
public loc_7d4b9a
.text segment byte public use32 'CODE'
sub_7d4b80:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d4b9a
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d4b9a
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [esp + 0Ch]
and eax, ecx
ret
loc_7d4b9a:
xor eax, eax
ret
db 090h,090h,090h
.text ends
end
