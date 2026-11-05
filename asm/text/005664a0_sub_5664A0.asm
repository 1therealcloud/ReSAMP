.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
extern sub_563950:near
public _sub_5664A0
public loc_5664a6
public loc_5664b2
public loc_5664c6
public loc_5664d2
.text segment byte public use32 'CODE'
_sub_5664A0:
push ebx
push ebp
push esi
push edi
xor ebp, ebp
loc_5664a6:
xor ebx, ebx
xor esi, esi
test ebp, ebp
setle bl
dec ebx
and ebx, ebp
loc_5664b2:
xor ecx, ecx
test esi, esi
setle cl
dec ecx
and ecx, esi
cmp ecx, 077h
jl short loc_5664c6
mov ecx, 077h
loc_5664c6:
mov eax, ebx
cmp eax, 077h
jl short loc_5664d2
mov eax, 077h
loc_5664d2:
imul eax, eax, 078h
add eax, ecx
lea edi, [eax*8 + _ZN6CWorld11ms_aSectorsE]
push edi
call near ptr sub_563950
add edi, 4
push edi
call near ptr sub_563950
add esp, 8
inc esi
cmp esi, 078h
jl short loc_5664b2
inc ebp
cmp ebp, 078h
jl short loc_5664a6
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
