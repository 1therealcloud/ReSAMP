.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1890:near
public sub_66a7b0
public loc_66a7f3
public loc_66a804
public loc_66a814
public loc_66a817
.text segment byte public use32 'CODE'
sub_66a7b0:
sub esp, 018h
lea eax, [ecx + 010h]
mov edx, dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
lea edx, [ecx + 01Ch]
mov eax, dword ptr [edx]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 8], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 4], eax
mov eax, dword ptr [edx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_66a7f3
lea esi, [edx + 4]
loc_66a7f3:
test eax, eax
mov esi, dword ptr [esi + 8]
mov dword ptr [esp + 018h], esi
lea esi, [eax + 030h]
jne short loc_66a804
lea esi, [edx + 4]
loc_66a804:
test eax, eax
mov esi, dword ptr [esi + 8]
mov dword ptr [esp + 0Ch], esi
je short loc_66a814
add eax, 030h
jmp short loc_66a817
loc_66a814:
lea eax, [edx + 4]
loc_66a817:
mov esi, dword ptr [eax + 8]
mov eax, dword ptr [esp + 024h]
mov dword ptr [eax + 8], esi
lea esi, [ecx + 028h]
push esi
add ecx, 034h
push ecx
lea ecx, [esp + 0Ch]
push ecx
lea ecx, [esp + 01Ch]
push ecx
push eax
push edx
call near ptr sub_5f1890
add esp, 018h
pop esi
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
