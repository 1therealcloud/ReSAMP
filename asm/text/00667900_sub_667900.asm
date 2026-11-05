.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_667900
public loc_667913
public loc_667929
.text segment byte public use32 'CODE'
sub_667900:
mov eax, dword ptr [ecx]
push esi
xor esi, esi
dec eax
test eax, eax
jle short loc_667929
push ebx
lea edx, [ecx + eax*4 + 4]
add ecx, 4
push edi
loc_667913:
mov ebx, dword ptr [edx]
mov edi, dword ptr [ecx]
mov dword ptr [ecx], ebx
inc esi
add ecx, 4
mov dword ptr [edx], edi
dec eax
sub edx, 4
cmp esi, eax
jl short loc_667913
pop edi
pop ebx
loc_667929:
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
