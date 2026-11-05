.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7303B0
public loc_7303d0
public loc_7303ef
public loc_7303f0
public loc_7303f8
.text segment byte public use32 'CODE'
_sub_7303B0:
sub esp, 014h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi]
xor ebx, ebx
test eax, eax
mov eax, dword ptr [esi + 010h]
jne short loc_7303f8
push edi
xor edi, edi
test eax, eax
jle short loc_7303ef
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_7303d0:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
lea edx, [esp + 0Ch]
push edx
push eax
call dword ptr [ecx + 034h]
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esi + 010h]
add ebx, edx
inc edi
cmp edi, eax
jl short loc_7303d0
loc_7303ef:
pop edi
loc_7303f0:
pop esi
mov eax, ebx
pop ebx
add esp, 014h
ret
loc_7303f8:
test eax, eax
je short loc_7303f0
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax]
lea edx, [esp + 8]
push edx
push eax
call dword ptr [ecx + 034h]
mov eax, dword ptr [esi + 010h]
imul eax, dword ptr [esp + 018h]
pop esi
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
