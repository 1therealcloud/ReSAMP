.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C3740
public loc_4c3750
public loc_4c3764
public loc_4c377f
.text segment byte public use32 'CODE'
_sub_4C3740:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4c3750
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c3750:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
mov dword ptr [esi + 8], 0
je short loc_4c3764
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c3764:
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
mov dword ptr [esi + 4], 0
je short loc_4c377f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 0Ch], 0
loc_4c377f:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
