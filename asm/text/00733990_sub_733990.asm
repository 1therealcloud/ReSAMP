.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
public _sub_733990
public loc_7339c6
public loc_7339e3
.text segment byte public use32 'CODE'
_sub_733990:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
lea edi, [ebx + ebx*2]
shl edi, 2
push edi
mov esi, ecx
call near ptr _Znaj
lea ecx, [esi + 024h]
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 020h], ecx
add esp, 4
test ebx, ebx
lea eax, [esi + 0Ch]
lea ecx, [esi + 018h]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 010h], esi
mov dword ptr [esi + 028h], ecx
je short loc_7339e3
mov edx, edi
loc_7339c6:
mov eax, dword ptr [esi + 030h]
mov edi, dword ptr [ecx + 8]
sub edx, 0Ch
add eax, edx
dec ebx
mov dword ptr [eax + 8], edi
mov edi, dword ptr [ecx + 8]
mov dword ptr [edi + 4], eax
mov dword ptr [eax + 4], ecx
mov dword ptr [ecx + 8], eax
jne short loc_7339c6
loc_7339e3:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
