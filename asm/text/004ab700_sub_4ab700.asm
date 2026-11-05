.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ab700
public loc_4ab713
public loc_4ab724
public loc_4ab72f
public loc_4ab740
public loc_4ab751
.text segment byte public use32 'CODE'
sub_4ab700:
mov eax, dword ptr [ecx + 8]
sub esp, 040h
push esi
push edi
xor edx, edx
xor edi, edi
test eax, eax
jle short loc_4ab72f
lea eax, [ecx + 0Ch]
loc_4ab713:
mov esi, dword ptr [eax]
test esi, esi
je short loc_4ab724
mov dword ptr [esp + edx*4 + 8], esi
inc edx
mov dword ptr [eax], 0
loc_4ab724:
mov esi, dword ptr [ecx + 8]
inc edi
add eax, 4
cmp edi, esi
jl short loc_4ab713
loc_4ab72f:
xor eax, eax
test edx, edx
mov dword ptr [ecx + 8], edx
jle short loc_4ab751
lea edx, [ecx + 0Ch]
jmp short loc_4ab740
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4ab740:
mov esi, dword ptr [esp + eax*4 + 8]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 8]
inc eax
add edx, 4
cmp eax, esi
jl short loc_4ab740
loc_4ab751:
pop edi
pop esi
add esp, 040h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
