.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7aaa7b:near
public sub_7ab769
public loc_7ab784
public loc_7ab787
public loc_7ab799
public loc_7ab7ae
public loc_7ab7ba
public loc_7ab7bc
.text segment byte public use32 'CODE'
sub_7ab769:
mov eax, dword ptr [ecx + 030h]
and eax, 0FFFFh
cmp eax, 0200h
jae short loc_7ab784
mov eax, dword ptr [ecx + 098h]
test byte ptr [eax + 3], 0FFh
jne short loc_7ab787
loc_7ab784:
xor eax, eax
ret
loc_7ab787:
push ebx
push esi
push edi
mov edi, dword ptr [eax + 4]
xor ebx, ebx
test edi, edi
jbe short loc_7ab7ba
mov esi, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + 8]
loc_7ab799:
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
cmp dword ptr [edx + 4], -1
jne short loc_7ab7ae
inc ebx
add eax, 4
cmp ebx, edi
jb short loc_7ab799
jmp short loc_7ab7ba
loc_7ab7ae:
push dword ptr [edx + 4]
call near ptr sub_7aaa7b
test eax, eax
jl short loc_7ab7bc
loc_7ab7ba:
xor eax, eax
loc_7ab7bc:
pop edi
pop esi
pop ebx
ret
.text ends
end
