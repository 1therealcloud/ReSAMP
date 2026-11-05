.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4c3820
public loc_4c3830
public loc_4c3844
public loc_4c385f
.text segment byte public use32 'CODE'
sub_4c3820:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_4c3830
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c3830:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esi + 0Ch], 0
je short loc_4c3844
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c3844:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi + 8], 0
je short loc_4c385f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 010h], 0
loc_4c385f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
