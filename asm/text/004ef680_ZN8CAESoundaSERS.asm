.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN8CAESoundaSERS_
public loc_4ef6a7
public loc_4ef78f
public loc_4ef790
.text segment byte public use32 'CODE'
_ZN8CAESoundaSERS_:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
cmp esi, edi
je near ptr loc_4ef790
mov ecx, dword ptr [esi + 8]
test ecx, ecx
push ebx
lea ebx, [esi + 8]
je short loc_4ef6a7
push ebx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [ebx], 0
loc_4ef6a7:
mov ax, word ptr [edi]
mov word ptr [esi], ax
mov cx, word ptr [edi + 2]
mov word ptr [esi + 2], cx
mov edx, dword ptr [edi + 4]
mov dword ptr [esi + 4], edx
mov eax, dword ptr [edi + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov ecx, dword ptr [edi + 010h]
mov dword ptr [esi + 010h], ecx
mov edx, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], edx
mov eax, dword ptr [edi + 018h]
mov dword ptr [esi + 018h], eax
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 01Ch], ecx
mov edx, dword ptr [edi + 020h]
mov dword ptr [esi + 020h], edx
lea eax, [edi + 024h]
mov edx, dword ptr [eax]
lea ecx, [esi + 024h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
lea ecx, [edi + 030h]
mov eax, dword ptr [ecx]
lea edx, [esi + 030h]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [edi + 03Ch]
mov dword ptr [esi + 03Ch], edx
mov eax, dword ptr [edi + 040h]
mov dword ptr [esi + 040h], eax
mov ecx, dword ptr [edi + 044h]
mov dword ptr [esi + 044h], ecx
mov edx, dword ptr [edi + 048h]
mov dword ptr [esi + 048h], edx
mov eax, dword ptr [edi + 04Ch]
mov dword ptr [esi + 04Ch], eax
mov ecx, dword ptr [edi + 050h]
mov dword ptr [esi + 050h], ecx
mov dl, byte ptr [edi + 054h]
mov byte ptr [esi + 054h], dl
mov ax, word ptr [edi + 056h]
mov word ptr [esi + 056h], ax
mov cx, word ptr [edi + 058h]
mov word ptr [esi + 058h], cx
mov dx, word ptr [edi + 05Ch]
mov word ptr [esi + 05Ch], dx
mov ax, word ptr [edi + 05Eh]
mov word ptr [esi + 05Eh], ax
mov ecx, dword ptr [edi + 060h]
mov dword ptr [esi + 060h], ecx
mov edx, dword ptr [edi + 064h]
mov dword ptr [esi + 064h], edx
mov ax, word ptr [edi + 068h]
mov word ptr [esi + 068h], ax
mov ecx, dword ptr [edi + 06Ch]
mov dword ptr [esi + 06Ch], ecx
mov dx, word ptr [edi + 070h]
mov word ptr [esi + 070h], dx
mov dword ptr [ebx], 0
mov eax, dword ptr [edi + 8]
test eax, eax
je short loc_4ef78f
mov dword ptr [ebx], eax
mov ecx, dword ptr [edi + 8]
push ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4ef78f:
pop ebx
loc_4ef790:
pop edi
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
