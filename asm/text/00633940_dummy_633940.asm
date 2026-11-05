.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_633940
public loc_633950
public loc_633963
.text segment byte public use32 'CODE'
dummy_633940:
mov eax, dword ptr [esp + 8]
test eax, eax
jge short loc_633963
xor eax, eax
lea edx, [ecx + 8]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_633950:
cmp dword ptr [edx], 0
je short loc_633963
inc eax
add edx, 4
cmp eax, 4
jl short loc_633950
xor eax, eax
ret 8
loc_633963:
mov edx, dword ptr [esp + 4]
mov dword ptr [ecx + eax*4 + 8], edx
ret 8
db 090h,090h
.text ends
end
