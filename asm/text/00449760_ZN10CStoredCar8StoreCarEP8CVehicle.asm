.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle13GetRemapIndexEv:near
extern __ftol2:near
extern unk_858628:byte
public _ZN10CStoredCar8StoreCarEP8CVehicle
public loc_44977d
public loc_449780
public loc_449790
public loc_449793
public loc_4497a5
public loc_4497a8
public loc_449847
public loc_449857
public loc_449864
public loc_449871
public loc_449883
public loc_44988f
public loc_44989f
public loc_4498ab
public loc_4498ba
public loc_4498c5
public loc_4498d3
.text segment byte public use32 'CODE'
_ZN10CStoredCar8StoreCarEP8CVehicle:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ax, word ptr [esi + 022h]
push edi
mov edi, ecx
mov word ptr [edi + 012h], ax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_44977d
add eax, 030h
jmp short loc_449780
loc_44977d:
lea eax, [esi + 4]
loc_449780:
mov ecx, dword ptr [eax]
mov dword ptr [edi], ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_449790
add eax, 030h
jmp short loc_449793
loc_449790:
lea eax, [esi + 4]
loc_449793:
mov edx, dword ptr [eax + 4]
mov dword ptr [edi + 4], edx
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_4497a5
add eax, 030h
jmp short loc_4497a8
loc_4497a5:
lea eax, [esi + 4]
loc_4497a8:
mov eax, dword ptr [eax + 8]
mov dword ptr [edi + 8], eax
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 010h]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [edi + 03Ch], al
mov edx, dword ptr [esi + 014h]
fld dword ptr [edx + 014h]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [edi + 03Dh], al
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 018h]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
mov byte ptr [edi + 03Eh], al
mov cl, byte ptr [esi + 0434h]
mov byte ptr [edi + 032h], cl
mov dl, byte ptr [esi + 0435h]
mov byte ptr [edi + 033h], dl
mov al, byte ptr [esi + 0436h]
mov byte ptr [edi + 034h], al
mov cl, byte ptr [esi + 0437h]
mov byte ptr [edi + 035h], cl
mov dl, byte ptr [esi + 01D2h]
mov byte ptr [edi + 036h], dl
mov eax, dword ptr [esi + 038Ch]
mov dword ptr [edi + 0Ch], eax
mov cl, byte ptr [esi + 0438h]
mov byte ptr [edi + 037h], cl
mov dl, byte ptr [esi + 0439h]
mov byte ptr [edi + 038h], dl
mov word ptr [edi + 010h], 0
test dword ptr [esi + 040h], 040000h
je short loc_449847
mov word ptr [edi + 010h], 1
loc_449847:
mov eax, dword ptr [esi + 040h]
mov ecx, 080000h
db 085h,0C1h ; test ecx, eax
je short loc_449857
or byte ptr [edi + 010h], 2
loc_449857:
test dword ptr [esi + 040h], 0800000h
je short loc_449864
or byte ptr [edi + 010h], 4
loc_449864:
test dword ptr [esi + 040h], 0100000h
je short loc_449871
or byte ptr [edi + 010h], 8
loc_449871:
test dword ptr [esi + 040h], 0200000h
mov eax, 010h
je short loc_449883
or word ptr [edi + 010h], ax
loc_449883:
test byte ptr [esi + 042Eh], al
je short loc_44988f
or byte ptr [edi + 010h], 020h
loc_44988f:
test dword ptr [esi + 038Ch], 020000h
je short loc_44989f
or byte ptr [edi + 010h], 040h
loc_44989f:
test dword ptr [esi + 038Ch], ecx
je short loc_4498ab
or byte ptr [edi + 010h], 080h
loc_4498ab:
mov eax, dword ptr [esi + 0590h]
test eax, eax
je short loc_4498ba
cmp eax, 9
jne short loc_4498c5
loc_4498ba:
mov al, byte ptr [esi + 04A8h]
and al, 7
mov byte ptr [edi + 039h], al
loc_4498c5:
lea ecx, [edi + 014h]
lea eax, [esi + 043Ah]
mov edx, 0Fh
loc_4498d3:
mov bx, word ptr [eax]
mov word ptr [ecx], bx
add eax, 2
add ecx, 2
dec edx
jne short loc_4498d3
mov ecx, esi
call near ptr _ZN8CVehicle13GetRemapIndexEv
mov byte ptr [edi + 03Ah], al
mov cl, byte ptr [esi + 048Ah]
mov byte ptr [edi + 03Bh], cl
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
