.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld11ms_aSectorsE:byte
public sub_407260
public loc_407278
public loc_407290
.text segment byte public use32 'CODE'
sub_407260:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
test eax, eax
setle cl
dec ecx
and ecx, eax
cmp ecx, 077h
jl short loc_407278
mov ecx, 077h
loc_407278:
mov eax, dword ptr [esp + 8]
xor edx, edx
test eax, eax
setle dl
dec edx
and eax, edx
cmp eax, 077h
jl short loc_407290
mov eax, 077h
loc_407290:
imul eax, eax, 078h
add eax, ecx
lea eax, [eax*8 + _ZN6CWorld11ms_aSectorsE]
ret
db 090h,090h,090h
.text ends
end
