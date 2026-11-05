.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d5060
public loc_7d508c
.text segment byte public use32 'CODE'
sub_7d5060:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d508c
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d508c
test byte ptr [eax + 8], 1
je short loc_7d508c
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d508c
mov eax, dword ptr [eax + 0FCh]
mov dword ptr [ecx], eax
mov eax, 1
ret
loc_7d508c:
xor eax, eax
ret
db 090h
.text ends
end
