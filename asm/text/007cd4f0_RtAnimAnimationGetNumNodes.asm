.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RtAnimAnimationGetNumNodes
public loc_7cd506
public loc_7cd510
.text segment byte public use32 'CODE'
_RtAnimAnimationGetNumNodes:
mov ecx, dword ptr [esp + 4]
push esi
push edi
xor eax, eax
mov edx, dword ptr [ecx]
mov esi, dword ptr [edx + 8]
mov edx, dword ptr [ecx + 010h]
mov ecx, edx
cmp dword ptr [ecx], edx
je short loc_7cd510
loc_7cd506:
mov edi, dword ptr [ecx + esi*1]
add ecx, esi
inc eax
cmp edi, edx
jne short loc_7cd506
loc_7cd510:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
