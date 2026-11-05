.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
public _sub_7338B0
public loc_7338e6
public loc_733903
.text segment byte public use32 'CODE'
_sub_7338B0:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
lea edi, [ebx + ebx*4]
shl edi, 2
push edi
mov esi, ecx
call near ptr _Znaj
lea ecx, [esi + 03Ch]
mov dword ptr [esi + 050h], eax
mov dword ptr [esi + 038h], ecx
add esp, 4
test ebx, ebx
lea eax, [esi + 014h]
lea ecx, [esi + 028h]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 020h], esi
mov dword ptr [esi + 048h], ecx
je short loc_733903
mov edx, edi
loc_7338e6:
mov eax, dword ptr [esi + 050h]
mov edi, dword ptr [ecx + 010h]
sub edx, 014h
add eax, edx
dec ebx
mov dword ptr [eax + 010h], edi
mov edi, dword ptr [ecx + 010h]
mov dword ptr [edi + 0Ch], eax
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [ecx + 010h], eax
jne short loc_7338e6
loc_733903:
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
