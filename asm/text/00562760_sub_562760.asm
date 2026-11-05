.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWanted14ReportCrimeNowE10eCrimeTypeRK7CVectorb:near
public sub_562760
public loc_562770
public loc_5627a3
public loc_5627bc
.text segment byte public use32 'CODE'
sub_562760:
push ebp
push esi
push edi
mov edi, ecx
lea esi, [edi + 04Ch]
mov ebp, 010h
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_562770:
mov ecx, dword ptr [esi - 018h]
test ecx, ecx
je short loc_5627bc
mov eax, dword ptr [esi - 010h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 01F4h
cmp edx, eax
jbe short loc_5627a3
cmp byte ptr [esi], 0
jne short loc_5627a3
lea eax, [esi - 0Ch]
xor edx, edx
mov dl, byte ptr [eax + 0Dh]
push edx
push eax
push ecx
mov ecx, edi
call near ptr _ZN7CWanted14ReportCrimeNowE10eCrimeTypeRK7CVectorb
mov byte ptr [esi], 1
loc_5627a3:
mov eax, dword ptr [esi - 010h]
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 02710h
cmp ecx, eax
jbe short loc_5627bc
mov dword ptr [esi - 018h], 0
loc_5627bc:
add esi, 01Ch
dec ebp
jne short loc_562770
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
