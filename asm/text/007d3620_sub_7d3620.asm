.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3590:near
public sub_7d3620
public loc_7d364d
public loc_7d3659
public loc_7d366b
.text segment byte public use32 'CODE'
sub_7d3620:
mov eax, dword ptr [esp + 8]
sub esp, 054h
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push esi
mov esi, dword ptr [esp + 05Ch]
push eax
push ecx
push esi
call near ptr sub_7d3590
mov cl, byte ptr [esp + 010h]
add esp, 0Ch
xor eax, eax
cmp cl, 023h
jne short loc_7d3659
mov eax, 1
mov cl, 020h
loc_7d364d:
cmp byte ptr [esp + eax*1 + 4], cl
je short loc_7d3659
inc eax
cmp eax, 0Fh
jl short loc_7d364d
loc_7d3659:
mov ecx, dword ptr [esi + 044h]
test ecx, ecx
je short loc_7d366b
lea edx, [esp + eax*1 + 4]
push edx
push esi
call ecx
add esp, 8
loc_7d366b:
pop esi
add esp, 054h
ret
.text ends
end
