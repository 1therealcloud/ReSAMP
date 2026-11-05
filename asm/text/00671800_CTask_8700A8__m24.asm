.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_669690:near
extern sub_66ebe0:near
extern sub_671750:near
public CTask_8700A8__m24
public loc_67181d
public loc_67182f
public loc_671850
public loc_671893
public loc_6718a4
public loc_6718a9
public loc_6718b8
.text segment byte public use32 'CODE'
CTask_8700A8__m24:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 03Ch]
xor ecx, ecx
cmp eax, ecx
push edi
jl short loc_67181d
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 040h], edx
mov dword ptr [esi + 044h], eax
mov byte ptr [esi + 048h], 1
loc_67181d:
test byte ptr [esi + 04Ch], 8
je short loc_67182f
mov dword ptr [esi + 050h], ecx
mov dword ptr [esi + 054h], ecx
mov dword ptr [esi + 058h], ecx
mov dword ptr [esi + 05Ch], ecx
loc_67182f:
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_671850
push edi
push 02C0h
mov ecx, esi
call near ptr sub_669690
pop edi
pop esi
ret 4
loc_671850:
mov eax, dword ptr [esi + 024h]
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 01Ch]
push ebp
push 1
push eax
push ecx
push edx
lea eax, [esi + 0Ch]
push eax
push edi
mov ecx, esi
call near ptr sub_671750
mov ebp, dword ptr [esi + 04Ch]
mov eax, dword ptr [esi + 038h]
and ebp, 0FFFFFFFBh
mov ecx, ebp
mov edx, ebp
shr edx, 1
test dl, 1
mov dword ptr [esi + 04Ch], ebp
mov ebp, dword ptr [esi + 030h]
je short loc_6718a4
mov edx, dword ptr [ebp]
cmp eax, edx
jne short loc_671893
mov eax, 0516h
jmp short loc_6718a9
loc_671893:
inc eax
sub eax, edx
neg eax
sbb eax, eax
and eax, 0FFFFFFFDh
add eax, 0387h
jmp short loc_6718a9
loc_6718a4:
mov eax, 0384h
loc_6718a9:
test cl, 8
pop ebp
je short loc_6718b8
push eax
push edi
mov ecx, esi
call near ptr sub_66ebe0
loc_6718b8:
push edi
push eax
mov ecx, esi
call near ptr sub_669690
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
