.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FE930
public loc_5fe93c
public loc_5fe945
public loc_5fe954
.text segment byte public use32 'CODE'
_sub_5FE930:
mov al, byte ptr [ecx + 020h]
test al, al
jne short loc_5fe93c
mov al, 1
ret 4
loc_5fe93c:
push esi
mov esi, dword ptr [esp + 8]
xor al, al
xor edx, edx
loc_5fe945:
cmp esi, dword ptr [ecx + edx*4]
je short loc_5fe954
inc edx
cmp edx, 4
jl short loc_5fe945
pop esi
ret 4
loc_5fe954:
mov al, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
