.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550AE0
public loc_550af0
public loc_550af7
public loc_550afc
.text segment byte public use32 'CODE'
_sub_550AE0:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_550afc
mov ecx, dword ptr [ecx + 4]
nop
loc_550af0:
cmp byte ptr [ecx + edx*1], 0
js short loc_550af7
inc eax
loc_550af7:
inc edx
cmp edx, esi
jl short loc_550af0
loc_550afc:
pop esi
ret
db 090h,090h
.text ends
end
