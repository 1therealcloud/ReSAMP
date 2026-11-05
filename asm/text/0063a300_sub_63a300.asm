.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_63a300
public loc_63a327
public loc_63a35a
.text segment byte public use32 'CODE'
sub_63a300:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_63a327
mov eax, dword ptr [esp + 8]
add esi, 02Ch
mov edx, dword ptr [esi]
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 4
loc_63a327:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_63a35a
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0320h
jne short loc_63a35a
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esp + 8]
add ecx, 038h
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
pop esi
ret 4
loc_63a35a:
mov eax, dword ptr [esp + 8]
mov dword ptr [eax], 0
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], 0
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
