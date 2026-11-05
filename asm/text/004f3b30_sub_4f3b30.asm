.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4f3b30
public loc_4f3b43
public loc_4f3b4b
public loc_4f3b52
.text segment byte public use32 'CODE'
sub_4f3b30:
mov eax, dword ptr [esp + 8]
test eax, eax
jbe short loc_4f3b52
mov edx, dword ptr [esp + 0Ch]
mov ecx, eax
mov eax, dword ptr [esp + 4]
push esi
loc_4f3b43:
test eax, eax
je short loc_4f3b4b
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
loc_4f3b4b:
add eax, 4
dec ecx
jne short loc_4f3b43
pop esi
loc_4f3b52:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
