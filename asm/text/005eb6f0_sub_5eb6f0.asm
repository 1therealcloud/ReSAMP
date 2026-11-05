.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb6f0
public loc_5eb6ff
public loc_5eb707
public loc_5eb718
public loc_5eb724
public loc_5eb72c
public loc_5eb72e
.text segment byte public use32 'CODE'
sub_5eb6f0:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 4]
test edx, edx
jne short loc_5eb6ff
xor ecx, ecx
jmp short loc_5eb707
loc_5eb6ff:
mov ecx, dword ptr [eax + 8]
sub ecx, edx
sar ecx, 2
loc_5eb707:
push ebx
push esi
xor esi, esi
test ecx, ecx
push edi
jle short loc_5eb72c
mov ebx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 010h]
loc_5eb718:
mov eax, dword ptr [edx]
cmp dword ptr [eax + 4], edi
jne short loc_5eb724
cmp dword ptr [eax + 8], ebx
je short loc_5eb72e
loc_5eb724:
inc esi
add edx, 4
cmp esi, ecx
jl short loc_5eb718
loc_5eb72c:
xor eax, eax
loc_5eb72e:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
