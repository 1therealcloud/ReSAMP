.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_550D50
public loc_550d60
public loc_550d67
public loc_550d6c
.text segment byte public use32 'CODE'
_sub_550D50:
push esi
mov esi, dword ptr [ecx + 8]
xor eax, eax
xor edx, edx
test esi, esi
jle short loc_550d6c
mov ecx, dword ptr [ecx + 4]
nop
loc_550d60:
cmp byte ptr [ecx + edx*1], 0
js short loc_550d67
inc eax
loc_550d67:
inc edx
cmp edx, esi
jl short loc_550d60
loc_550d6c:
pop esi
ret
db 090h,090h
.text ends
end
