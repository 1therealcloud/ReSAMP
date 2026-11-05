.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern a1_0_12_0:byte
extern aApplicationUsesDepre:byte
extern sub_7d0df0:near
extern sub_7d2c20:near
extern sub_7d3510:near
extern sub_7dea80:near
extern sub_7deb60:near
extern sub_7debd0:near
public sub_7d05d0
public loc_7d05e9
public loc_7d05f7
public loc_7d060c
public loc_7d0639
.text segment byte public use32 'CODE'
sub_7d05d0:
mov edx, dword ptr [esp + 8]
sub esp, 040h
mov eax, offset a1_0_12_0
push ebx
push ebp
mov ebp, dword ptr [esp + 04Ch]
push esi
push edi
sub edx, eax
mov ebx, dword ptr [ebp]
loc_7d05e9:
mov cl, byte ptr [eax]
cmp byte ptr [edx + eax*1], cl
jne short loc_7d05f7
inc eax
test cl, cl
jne short loc_7d05e9
jmp short loc_7d060c
loc_7d05f7:
push offset aApplicationUsesDepre
push ebx
mov dword ptr [ebx + 044h], 0
call near ptr sub_7d3510
add esp, 8
loc_7d060c:
mov eax, dword ptr [esp + 05Ch]
mov ecx, 010h
mov esi, ebx
lea edi, [esp + 010h]
cmp eax, 01F4h
rep movsd
jae short loc_7d0639
push ebx
call near ptr sub_7deb60
push 1
call near ptr sub_7dea80
mov ebx, eax
add esp, 8
mov dword ptr [ebp], ebx
loc_7d0639:
mov ecx, 07Dh
xor eax, eax
mov edi, ebx
push eax
rep stosd
mov ecx, 010h
lea esi, [esp + 014h]
mov edi, ebx
push eax
push eax
push ebx
rep movsd
call near ptr sub_7d2c20
push 02000h
push ebx
mov dword ptr [ebx + 0B0h], 02000h
call near ptr sub_7debd0
push 0
push 0
push 1
push 0
push ebx
mov dword ptr [ebx + 0ACh], eax
call near ptr sub_7d0df0
add esp, 02Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 040h
ret
db 090h,090h
.text ends
end
