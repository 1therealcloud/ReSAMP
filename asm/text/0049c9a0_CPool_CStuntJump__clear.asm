.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CPool_CStuntJump__clear
public loc_49c9ac
public loc_49c9cf
.text segment byte public use32 'CODE'
_CPool_CStuntJump__clear:
mov edx, dword ptr [ecx + 8]
xor eax, eax
test edx, edx
jle short loc_49c9cf
push ebx
lea ebx, [ebx]
loc_49c9ac:
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add edx, eax
or bl, 080h
mov byte ptr [edx], bl
mov edx, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add edx, eax
and bl, 080h
mov byte ptr [edx], bl
mov edx, dword ptr [ecx + 8]
inc eax
cmp eax, edx
jl short loc_49c9ac
pop ebx
loc_49c9cf:
ret
db 0F6h,0FFh,068h,07Ch,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
