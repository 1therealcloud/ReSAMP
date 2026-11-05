.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72fe80:near
extern sub_72fff0:near
extern sub_730020:near
extern sub_730ad0:near
extern unk_858c54:byte
extern unk_8d6084:byte
extern unk_c87c60:byte
extern unk_c87c68:byte
extern unk_c87c74:byte
extern unk_c87c78:byte
extern unk_c87c7c:byte
extern unk_c87c80:byte
extern unk_c87c84:byte
public sub_730b70
public loc_730b99
public loc_730bd3
public loc_730be0
public loc_730bfb
public loc_730c07
public loc_730c6a
public loc_730c90
public loc_730cab
public loc_730cfd
public loc_730d19
public loc_730d1f
.text segment byte public use32 'CODE'
sub_730b70:
mov al, byte ptr ds:[unk_8d6084]
sub esp, 024h
test al, al
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 038h]
mov ebp, 1
je near ptr loc_730d19
mov eax, dword ptr [edi]
push edi
call dword ptr [eax + 034h]
cmp eax, ebp
jbe short loc_730b99
xor ebp, ebp
loc_730b99:
mov ecx, dword ptr [edi]
lea edx, [esp + 014h]
push edx
push 0
push edi
call dword ptr [ecx + 044h]
mov ebx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
cmp ebx, eax
mov ecx, dword ptr ds:[unk_c87c60]
jne short loc_730c07
mov edx, 1
cmp ecx, edx
jle short loc_730c07
test ebx, ebx
mov dword ptr [esp + 010h], ebx
fild dword ptr [esp + 010h]
jge short loc_730bd3
fadd dword ptr ds:[unk_858c54]
loc_730bd3:
fstp dword ptr [esp + 010h]
mov esi, offset unk_c87c84
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_730be0:
fild dword ptr [esi + 4]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 044h
jp short loc_730bfb
mov eax, dword ptr [esp + 014h]
cmp eax, dword ptr [esi]
jne short loc_730bfb
cmp ebp, dword ptr [esi + 8]
je short loc_730c6a
loc_730bfb:
inc edx
add esi, 01Ch
cmp edx, ecx
jl short loc_730be0
mov eax, dword ptr [esp + 030h]
loc_730c07:
cmp ecx, 011h
jge near ptr loc_730cab
cmp ebx, eax
jne near ptr loc_730cab
cmp ebx, 020h
jb near ptr loc_730cab
cmp ebx, 0100h
ja near ptr loc_730d19
mov eax, dword ptr [esp + 014h]
imul ecx, ecx, 01Ch
push 010h
push ebp
push ebx
push eax
add ecx, offset unk_c87c68
call near ptr sub_72fe80
mov esi, dword ptr ds:[unk_c87c60]
mov ecx, esi
imul ecx, ecx, 01Ch
push edi
add ecx, offset unk_c87c68
call near ptr sub_72fff0
inc esi
pop edi
mov dword ptr ds:[unk_c87c60], esi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_730c6a:
mov ebx, dword ptr [esi + 010h]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
inc ebx
cmp eax, ecx
mov dword ptr [esi + 010h], ebx
jge short loc_730c90
mov ecx, dword ptr [esi + 018h]
mov dword ptr [ecx + eax*4], edi
mov eax, dword ptr [esi + 014h]
pop edi
inc eax
mov dword ptr [esi + 014h], eax
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_730c90:
lea edx, [ecx + ecx*1]
push edx
mov ecx, esi
call near ptr sub_730020
push edi
mov ecx, esi
call near ptr sub_730ad0
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
loc_730cab:
cmp ebx, 0100h
ja short loc_730d19
cmp eax, 0100h
ja short loc_730d19
mov esi, dword ptr ds:[unk_c87c78]
mov eax, dword ptr ds:[unk_c87c7c]
mov ecx, dword ptr ds:[unk_c87c74]
inc esi
cmp eax, ecx
mov dword ptr ds:[unk_c87c78], esi
jl short loc_730cfd
lea edx, [ecx + ecx*1]
push edx
mov ecx, offset unk_c87c68
call near ptr sub_730020
mov eax, dword ptr ds:[unk_c87c78]
mov ecx, dword ptr ds:[unk_c87c74]
mov dword ptr ds:[unk_c87c78], eax
mov eax, dword ptr ds:[unk_c87c7c]
cmp eax, ecx
jge short loc_730d1f
loc_730cfd:
mov ecx, dword ptr ds:[unk_c87c80]
mov dword ptr [ecx + eax*4], edi
mov eax, dword ptr ds:[unk_c87c7c]
pop edi
pop esi
inc eax
pop ebp
mov dword ptr ds:[unk_c87c7c], eax
pop ebx
add esp, 024h
ret
loc_730d19:
mov edx, dword ptr [edi]
push edi
call dword ptr [edx + 8]
loc_730d1f:
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
