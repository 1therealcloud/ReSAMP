.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CShopping12ms_numPricesE:byte
extern unk_a986f0:byte
extern unk_a98700:byte
public sub_49ada0
public loc_49adb6
public loc_49adc2
public loc_49adc5
.text segment byte public use32 'CODE'
sub_49ada0:
mov edx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
push esi
xor eax, eax
test edx, edx
jle short loc_49adc2
mov esi, dword ptr [esp + 8]
mov ecx, offset unk_a986f0
loc_49adb6:
cmp dword ptr [ecx], esi
je short loc_49adc5
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_49adb6
loc_49adc2:
or eax, 0FFFFFFFFh
loc_49adc5:
lea eax, [eax + eax*2]
lea eax, [eax*8 + unk_a98700]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
