.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50e420
public loc_50e447
.text segment byte public use32 'CODE'
sub_50e420:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_50e447
add eax, 020h
mov ecx, eax
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 4
loc_50e447:
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], 03F800000h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
