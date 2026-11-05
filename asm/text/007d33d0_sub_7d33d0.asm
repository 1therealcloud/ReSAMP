.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d3010:near
extern sub_7dec70:near
public sub_7d33d0
public loc_7d3419
.text segment byte public use32 'CODE'
sub_7d33d0:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
push -1
push 07FFFh
push edi
push esi
call near ptr sub_7d3010
mov eax, dword ptr [esi + 01D0h]
add esp, 010h
test eax, eax
je short loc_7d3419
mov eax, dword ptr [esi + 01D4h]
push eax
push esi
call near ptr sub_7dec70
add esp, 8
mov dword ptr [esi + 01D4h], 0
mov dword ptr [esi + 01D0h], 0
loc_7d3419:
mov ecx, 048h
xor eax, eax
rep stosd
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
