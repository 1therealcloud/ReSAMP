.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CPathFind30UnMarkAllRoadNodesAsDontWanderEv
public loc_44d410
public loc_44d424
public loc_44d43a
.text segment byte public use32 'CODE'
_ZN9CPathFind30UnMarkAllRoadNodesAsDontWanderEv:
push ebx
push esi
push edi
add ecx, 010C4h
mov edi, 040h
mov bl, 0FBh
loc_44d410:
mov eax, dword ptr [ecx - 08C0h]
test eax, eax
je short loc_44d43a
mov eax, dword ptr [ecx]
xor edx, edx
test eax, eax
jle short loc_44d43a
xor esi, esi
loc_44d424:
mov eax, dword ptr [ecx - 08C0h]
and byte ptr [esi + eax*1 + 019h], bl
add eax, esi
mov eax, dword ptr [ecx]
inc edx
add esi, 01Ch
cmp edx, eax
jl short loc_44d424
loc_44d43a:
add ecx, 4
dec edi
jne short loc_44d410
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
