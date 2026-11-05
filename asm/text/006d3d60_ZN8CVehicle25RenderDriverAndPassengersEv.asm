.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CVehicle25RenderDriverAndPassengersEv
public loc_6d3d7c
public loc_6d3d87
public loc_6d3d9b
.text segment byte public use32 'CODE'
_ZN8CVehicle25RenderDriverAndPassengersEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
push edi
je short loc_6d3d7c
cmp dword ptr [ecx + 0530h], 032h
jne short loc_6d3d7c
mov eax, dword ptr [ecx]
call dword ptr [eax + 048h]
loc_6d3d7c:
add esi, 0464h
mov edi, 8
loc_6d3d87:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_6d3d9b
cmp dword ptr [ecx + 0530h], 032h
jne short loc_6d3d9b
mov edx, dword ptr [ecx]
call dword ptr [edx + 048h]
loc_6d3d9b:
add esi, 4
dec edi
jne short loc_6d3d87
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
