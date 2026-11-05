.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_5EB2A0
public loc_5eb2b3
public loc_5eb2bb
public loc_5eb2c2
.text segment byte public use32 'CODE'
dummy_5EB2A0:
mov eax, dword ptr [esp + 8]
test eax, eax
jbe short loc_5eb2c2
mov edx, dword ptr [esp + 0Ch]
mov ecx, eax
mov eax, dword ptr [esp + 4]
push esi
loc_5eb2b3:
test eax, eax
je short loc_5eb2bb
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
loc_5eb2bb:
add eax, 4
dec ecx
jne short loc_5eb2b3
pop esi
loc_5eb2c2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
