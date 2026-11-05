.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping12ms_numPricesE:byte
extern unk_a986f0:byte
extern unk_a986f8:byte
extern unk_a986fc:byte
public sub_49ade0
public loc_49adf6
public loc_49ae02
public loc_49ae05
public loc_49ae1e
public loc_49ae29
.text segment byte public use32 'CODE'
sub_49ade0:
mov edx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
push esi
xor eax, eax
test edx, edx
jle short loc_49ae02
mov esi, dword ptr [esp + 8]
mov ecx, offset unk_a986f0
loc_49adf6:
cmp dword ptr [ecx], esi
je short loc_49ae05
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_49adf6
loc_49ae02:
or eax, 0FFFFFFFFh
loc_49ae05:
mov ecx, dword ptr [esp + 0Ch]
xor edx, edx
sub ecx, edx
pop esi
je short loc_49ae1e
dec ecx
jne short loc_49ae29
lea eax, [eax + eax*2]
mov eax, dword ptr [eax*8 + unk_a986fc]
ret
loc_49ae1e:
lea ecx, [eax + eax*2]
mov eax, dword ptr [ecx*8 + unk_a986f8]
ret
loc_49ae29:
mov eax, edx
ret
db 090h,090h,090h,090h
.text ends
end
