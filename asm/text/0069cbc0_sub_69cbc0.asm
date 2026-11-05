.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_69cbc0
public loc_69cbe0
public loc_69cbf1
public loc_69cc23
.text segment byte public use32 'CODE'
sub_69cbc0:
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
xor edx, edx
db 03Ah,0C2h ; cmp al, dl
jne short loc_69cbe0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], edx
mov byte ptr [esi + 010h], 1
cmp byte ptr [esi + 010h], dl
je short loc_69cc23
loc_69cbe0:
cmp byte ptr [esi + 011h], dl
je short loc_69cbf1
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 8], ecx
mov byte ptr [esi + 011h], dl
loc_69cbf1:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esi + 0Ch]
add eax, ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, eax
sbb al, al
inc al
db 03Ah,0C2h ; cmp al, dl
je short loc_69cc23
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 0Ch], 01388h
mov byte ptr [esi + 010h], 1
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 4]
loc_69cc23:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
