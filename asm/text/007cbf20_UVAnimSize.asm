.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
public _UVAnimSize
public loc_7cbf31
public loc_7cbf43
public loc_7cbf51
public loc_7cbf59
.text segment byte public use32 'CODE'
_UVAnimSize:
mov edx, dword ptr ds:[UVAnimOffset]
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
lea ecx, [edx + esi*1 + 8]
loc_7cbf31:
cmp dword ptr [ecx], 0
jne short loc_7cbf43
inc eax
add ecx, 4
cmp eax, 8
jb short loc_7cbf31
xor eax, eax
pop esi
ret
loc_7cbf43:
lea ecx, [edx + esi*1 + 8]
mov eax, 010h
mov edx, 8
loc_7cbf51:
cmp dword ptr [ecx], 0
je short loc_7cbf59
add eax, 020h
loc_7cbf59:
add ecx, 4
dec edx
jne short loc_7cbf51
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
