.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwFrameListFindFrame
public loc_8076f4
public loc_807700
public loc_807704
.text segment byte public use32 'CODE'
__rwFrameListFindFrame:
mov ecx, dword ptr [esp + 4]
xor eax, eax
push esi
mov edx, dword ptr [ecx + 4]
test edx, edx
jle short loc_807700
mov ecx, dword ptr [ecx]
mov esi, dword ptr [esp + 0Ch]
loc_8076f4:
cmp dword ptr [ecx], esi
je short loc_807704
inc eax
add ecx, 4
cmp eax, edx
jl short loc_8076f4
loc_807700:
xor eax, eax
pop esi
ret
loc_807704:
mov ecx, dword ptr [esp + 010h]
pop esi
mov dword ptr [ecx], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
