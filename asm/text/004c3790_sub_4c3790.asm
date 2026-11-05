.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4c3790
public loc_4c37a3
public loc_4c37b3
public loc_4c37c3
public loc_4c37d3
public loc_4c37e3
public loc_4c37f3
public loc_4c3803
public loc_4c3816
.text segment byte public use32 'CODE'
sub_4c3790:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 020h]
push edi
xor edi, edi
cmp ecx, edi
je short loc_4c37a3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c37a3:
mov ecx, dword ptr [esi + 024h]
cmp ecx, edi
mov dword ptr [esi + 020h], edi
je short loc_4c37b3
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c37b3:
mov ecx, dword ptr [esi + 028h]
cmp ecx, edi
mov dword ptr [esi + 024h], edi
je short loc_4c37c3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c37c3:
mov ecx, dword ptr [esi + 02Ch]
cmp ecx, edi
mov dword ptr [esi + 028h], edi
je short loc_4c37d3
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c37d3:
mov ecx, dword ptr [esi + 030h]
cmp ecx, edi
mov dword ptr [esi + 02Ch], edi
je short loc_4c37e3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c37e3:
mov dword ptr [esi + 030h], edi
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, edi
je short loc_4c37f3
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4c37f3:
mov ecx, dword ptr [esi + 8]
cmp ecx, edi
mov dword ptr [esi + 0Ch], edi
je short loc_4c3803
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4c3803:
mov ecx, dword ptr [esi + 010h]
cmp ecx, edi
mov dword ptr [esi + 8], edi
je short loc_4c3816
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
mov dword ptr [esi + 010h], edi
loc_4c3816:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
