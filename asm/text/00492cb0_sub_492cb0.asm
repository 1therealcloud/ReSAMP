.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_492cb0
public loc_492cbf
public loc_492cd6
public loc_492cdc
.text segment byte public use32 'CODE'
sub_492cb0:
push esi
mov esi, dword ptr [esp + 8]
xor edx, edx
mov byte ptr [ecx + 020h], 1
xor al, al
lea ecx, [ecx]
loc_492cbf:
test al, al
jne short loc_492cdc
cmp dword ptr [ecx + edx*4], -1
jne short loc_492cd6
mov dword ptr [ecx + edx*4], 0FFFFFFFEh
mov dword ptr [ecx + edx*4 + 010h], esi
mov al, 1
loc_492cd6:
inc edx
cmp edx, 4
jl short loc_492cbf
loc_492cdc:
pop esi
ret 4
db 016h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
