.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_65d2e0:near
public CTaskComplexFleeAnyMeans__m20
public loc_65d56c
public loc_65d584
public loc_65d5b8
public loc_65d5ce
public loc_65d5fb
public loc_65d61a
public loc_65d621
public loc_65d62b
public loc_65d634
public loc_65d648
.text segment byte public use32 'CODE'
CTaskComplexFleeAnyMeans__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
add eax, 0FFFFFD42h
cmp eax, 0E2h
db 0Fh,087h,0CDh,00h,00h,00h ; ja 0x65d62b
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x65d648]
dd offset loc_65d648
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x65d634]
dd offset loc_65d634
loc_65d56c:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr sub_65d2e0
mov edi, eax
pop edi
pop esi
ret 4
loc_65d584:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_65d5b8
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_65d5b8
push eax
push 02D4h
mov ecx, esi
call near ptr sub_65d2e0
mov edi, eax
pop edi
mov dword ptr [esi + 050h], 0
pop esi
ret 4
loc_65d5b8:
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 024h]
mov edi, eax
pop edi
mov dword ptr [esi + 050h], 0
pop esi
ret 4
loc_65d5ce:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_65d621
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_65d621
push eax
push 02D4h
mov ecx, esi
call near ptr sub_65d2e0
mov edi, eax
pop edi
pop esi
ret 4
loc_65d5fb:
mov eax, dword ptr [esi + 050h]
test eax, eax
mov eax, dword ptr [esp + 0Ch]
je short loc_65d61a
push eax
push 02BEh
mov ecx, esi
call near ptr sub_65d2e0
mov edi, eax
pop edi
pop esi
ret 4
loc_65d61a:
mov dword ptr [esi + 050h], 0
loc_65d621:
mov edx, dword ptr [esi]
mov ecx, esi
push eax
call dword ptr [edx + 024h]
mov edi, eax
loc_65d62b:
mov eax, edi
pop edi
pop esi
ret 4
mov edi, edi
loc_65d634:
dd offset loc_65d584
dd offset loc_65d5ce
dd offset loc_65d5fb
dd offset loc_65d56c
dd offset loc_65d62b
loc_65d648:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,02h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,03h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,03h,090h,090h,090h,090h,090h
.text ends
end
