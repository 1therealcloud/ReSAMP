.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_669650:near
extern sub_669690:near
extern sub_66ebe0:near
extern sub_671750:near
public CTask_8700A8__m20
public loc_6718f5
public loc_671956
public loc_671989
public loc_671996
public loc_6719cc
public loc_6719e5
public loc_6719ee
public loc_6719f9
public loc_671a12
public loc_671a32
public loc_671a6d
public loc_671a8d
public loc_671a9c
public loc_671aa7
.text segment byte public use32 'CODE'
CTask_8700A8__m20:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 048h]
push edi
xor edi, edi
test al, al
je short loc_671956
test al, al
je short loc_671956
mov al, byte ptr [esi + 049h]
test al, al
je short loc_6718f5
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 040h], eax
mov byte ptr [esi + 049h], 0
loc_6718f5:
mov eax, dword ptr [esi + 040h]
mov ecx, dword ptr [esi + 044h]
mov ebx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, eax
cmp ebx, ecx
sbb al, al
inc al
test al, al
je short loc_671956
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CBh
jne short loc_671956
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
push 0
lea ecx, [esi + 0Ch]
mov ebx, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], ebx
mov dword ptr [edx + 8], ecx
mov ecx, edi
call dword ptr [eax + 038h]
push edi
push 0516h
mov ecx, esi
call near ptr sub_669690
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_671956:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C0h
jne short loc_671996
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
push eax
mov ecx, esi
je short loc_671989
push 0516h
call near ptr sub_669690
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_671989:
mov edx, dword ptr [esi]
call dword ptr [edx + 024h]
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_671996:
mov ebx, dword ptr [esi + 04Ch]
mov eax, ebx
shr eax, 1
test al, 1
je near ptr loc_671a32
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0387h
jg short loc_6719ee
je short loc_6719e5
cmp eax, 0CBh
je short loc_6719cc
cmp eax, 0384h
je short loc_6719f9
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
loc_6719cc:
mov ecx, dword ptr [esp + 010h]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_669690
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_6719e5:
mov eax, dword ptr [esi + 038h]
inc eax
mov dword ptr [esi + 038h], eax
jmp short loc_671a12
loc_6719ee:
cmp eax, 039Eh
jne near ptr loc_671aa7
loc_6719f9:
mov edi, dword ptr [esi + 038h]
mov ecx, dword ptr [esi + 02Ch]
inc edi
mov dword ptr [esi + 038h], edi
mov edx, dword ptr [ecx]
mov eax, edi
cmp eax, edx
jge short loc_671a12
mov edx, dword ptr [ecx + eax*4 + 4]
mov dword ptr [esi + 034h], edx
loc_671a12:
mov ecx, dword ptr [esi + 030h]
mov edx, dword ptr [esi + 04Ch]
push ecx
mov ecx, edx
shr ecx, 1
and ecx, 0FFFFFF01h
push ecx
push eax
call near ptr sub_669650
add esp, 0Ch
test dl, 8
jmp short loc_671a8d
loc_671a32:
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 030h]
mov edi, dword ptr [edx]
inc ecx
cmp ecx, edi
jne short loc_671a6d
mov edx, dword ptr [esi + 024h]
mov eax, dword ptr [esi + 020h]
mov ecx, dword ptr [esi + 01Ch]
mov edi, dword ptr [esp + 010h]
push 1
push edx
push eax
push ecx
lea edx, [esi + 0Ch]
push edx
push edi
mov ecx, esi
call near ptr sub_671750
mov eax, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [eax + 024h]
mov edi, eax
pop edi
pop esi
pop ebx
ret 4
loc_671a6d:
mov edi, dword ptr [esi + 02Ch]
push edx
and eax, 0FFFFFF01h
mov dword ptr [esi + 038h], ecx
mov edi, dword ptr [edi + ecx*4 + 4]
push eax
push ecx
mov dword ptr [esi + 034h], edi
call near ptr sub_669650
add esp, 0Ch
test bl, 8
loc_671a8d:
mov edi, dword ptr [esp + 010h]
je short loc_671a9c
push eax
mov ecx, esi
push edi
call near ptr sub_66ebe0
loc_671a9c:
push edi
push eax
mov ecx, esi
call near ptr sub_669690
mov edi, eax
loc_671aa7:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h
.text ends
end
