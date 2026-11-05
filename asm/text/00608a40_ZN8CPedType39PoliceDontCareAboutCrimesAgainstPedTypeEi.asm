.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi
public loc_608a4e
public loc_608a5b
.text segment byte public use32 'CODE'
_ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi:
mov eax, dword ptr [esp + 4]
cmp eax, 7
jl short loc_608a4e
cmp eax, 010h
jle short loc_608a5b
loc_608a4e:
cmp eax, 014h
je short loc_608a5b
cmp eax, 011h
je short loc_608a5b
xor eax, eax
ret
loc_608a5b:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
