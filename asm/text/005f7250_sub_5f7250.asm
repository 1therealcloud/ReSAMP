.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE:byte
public sub_5f7250
public loc_5f7261
public loc_5f7280
public loc_5f72a0
public loc_5f72c0
public loc_5f72f0
.text segment byte public use32 'CODE'
sub_5f7250:
push esi
mov eax, ecx
push edi
xor edx, edx
lea esi, [eax + 0Ch]
mov ecx, 8
or edi, 0FFFFFFFFh
loc_5f7261:
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], dl
add esi, 014h
dec ecx
jne short loc_5f7261
lea esi, [eax + 0ACh]
mov ecx, 8
loc_5f7280:
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], dl
add esi, 014h
dec ecx
jne short loc_5f7280
lea esi, [eax + 014Ch]
mov ecx, 8
nop
loc_5f72a0:
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], dl
add esi, 014h
dec ecx
jne short loc_5f72a0
lea esi, [eax + 01ECh]
mov ecx, 8
nop
loc_5f72c0:
mov dword ptr [esi], edx
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], dl
add esi, 014h
dec ecx
jne short loc_5f72c0
mov dword ptr [eax + 0298h], edi
mov dword ptr [eax + 029Ch], edi
lea esi, [eax + 010h]
mov ecx, 8
jmp short loc_5f72f0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f72f0:
mov dword ptr [esi - 4], edx
mov dword ptr [esi], edx
mov dword ptr [esi + 09Ch], edx
mov dword ptr [esi + 0A0h], edx
mov dword ptr [esi + 013Ch], edx
mov dword ptr [esi + 0140h], edx
mov dword ptr [esi + 01DCh], edx
mov dword ptr [esi + 01E0h], edx
add esi, 014h
dec ecx
jne short loc_5f72f0
pop edi
mov dword ptr [eax + 028Ch], offset _ZN30CPedGroupDefaultTaskAllocators22ms_standStillAllocatorE
mov dword ptr [eax + 0290h], edx
mov dword ptr [eax + 0294h], edx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
