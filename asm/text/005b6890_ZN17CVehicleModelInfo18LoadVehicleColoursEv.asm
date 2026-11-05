.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr8ReadLineEiPci:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDDD_0:byte
extern aDataCarcols_da:byte
extern aR:byte
extern aSDDDDDDDDDDDDD:byte
extern aSDDDDDDDDDDD_0:byte
extern sscanf:near
extern unk_b4e481:byte
public _ZN17CVehicleModelInfo18LoadVehicleColoursEv
public loc_5b68e0
public loc_5b68f0
public loc_5b690b
public loc_5b6922
public loc_5b6932
public loc_5b6935
public loc_5b6949
public loc_5b6994
public loc_5b69c8
public loc_5b69fa
public loc_5b6a1d
public loc_5b6a70
public loc_5b6a79
public loc_5b6a85
public loc_5b6b50
public loc_5b6b77
public loc_5b6cd8
public loc_5b6d00
public loc_5b6d04
public loc_5b6d2b
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo18LoadVehicleColoursEv:
sub esp, 04D8h
push ebx
push ebp
push esi
push offset aR
xor ebp, ebp
push offset aDataCarcols_da
xor ebx, ebx
mov dword ptr [esp + 014h], ebp
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov esi, eax
push 0400h
lea eax, [esp + 0F0h]
push eax
push esi
mov dword ptr [esp + 028h], esi
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 014h
test al, al
je near ptr loc_5b6d2b
mov dword ptr [esp + 010h], offset unk_b4e481
push edi
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b68e0:
mov al, byte ptr [esp + 0E8h]
xor ecx, ecx
cmp al, 020h
ja short loc_5b690b
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b68f0:
mov al, byte ptr [esp + ecx*1 + 0E8h]
db 03Ah,0C3h ; cmp al, bl
je short loc_5b690b
cmp al, 0Ah
je short loc_5b690b
mov al, byte ptr [esp + ecx*1 + 0E9h]
inc ecx
cmp al, 020h
jbe short loc_5b68f0
loc_5b690b:
mov dl, byte ptr [esp + ecx*1 + 0E8h]
cmp dl, 0Ah
lea edi, [esp + ecx*1 + 0E8h]
mov esi, ecx
mov eax, edi
je short loc_5b6949
loc_5b6922:
mov dl, byte ptr [eax]
db 03Ah,0D3h ; cmp dl, bl
je short loc_5b6949
cmp dl, 02Ch
je short loc_5b6932
cmp dl, 0Dh
jne short loc_5b6935
loc_5b6932:
mov byte ptr [eax], 020h
loc_5b6935:
inc esi
mov dl, byte ptr [esp + esi*1 + 0E8h]
cmp dl, 0Ah
lea eax, [esp + esi*1 + 0E8h]
jne short loc_5b6922
loc_5b6949:
mov byte ptr [esp + esi*1 + 0E8h], bl
mov al, byte ptr [edi]
cmp al, 023h
je near ptr loc_5b6d04
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_5b6d04
cmp ebp, ebx
jne near ptr loc_5b69fa
cmp al, 063h
jne near ptr loc_5b6d04
cmp byte ptr [esp + ecx*1 + 0E9h], 06Fh
jne short loc_5b6994
cmp byte ptr [esp + ecx*1 + 0EAh], 06Ch
jne short loc_5b6994
mov ebp, 1
mov dword ptr [esp + 010h], ebp
jmp near ptr loc_5b6d04
loc_5b6994:
cmp al, 063h
jne near ptr loc_5b6d04
cmp byte ptr [esp + ecx*1 + 0E9h], 061h
jne short loc_5b69c8
cmp byte ptr [esp + ecx*1 + 0EAh], 072h
jne short loc_5b69c8
cmp byte ptr [esp + ecx*1 + 0EBh], 034h
jne short loc_5b69c8
mov ebp, 3
mov dword ptr [esp + 010h], ebp
jmp near ptr loc_5b6d04
loc_5b69c8:
cmp al, 063h
jne near ptr loc_5b6d04
cmp byte ptr [esp + ecx*1 + 0E9h], 061h
jne near ptr loc_5b6d04
cmp byte ptr [esp + ecx*1 + 0EAh], 072h
jne near ptr loc_5b6d04
mov ebp, 2
mov dword ptr [esp + 010h], ebp
jmp near ptr loc_5b6d04
loc_5b69fa:
cmp al, 065h
jne short loc_5b6a1d
cmp byte ptr [esp + ecx*1 + 0E9h], 06Eh
jne short loc_5b6a1d
cmp byte ptr [esp + ecx*1 + 0EAh], 064h
jne short loc_5b6a1d
xor ebp, ebp
mov dword ptr [esp + 010h], ebp
jmp near ptr loc_5b6d04
loc_5b6a1d:
cmp ebp, 1
jne short loc_5b6a85
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 0F4h]
push offset aDDD_0
push ecx
call near ptr sscanf
mov ecx, dword ptr [esp + 028h]
mov al, byte ptr [esp + 030h]
mov dl, byte ptr [esp + 038h]
mov byte ptr [ecx], al
mov al, byte ptr [edi]
mov byte ptr [ecx - 1], dl
mov dl, byte ptr [esp + 034h]
add esp, 014h
cmp al, 023h
mov byte ptr [ecx + 1], dl
mov byte ptr [ecx + 2], 0FFh
je short loc_5b6a79
mov eax, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5b6a70:
mov dl, byte ptr [eax + 1]
inc eax
cmp dl, 023h
jne short loc_5b6a70
loc_5b6a79:
add ecx, 4
mov dword ptr [esp + 014h], ecx
jmp near ptr loc_5b6d04
loc_5b6a85:
cmp ebp, 2
jne near ptr loc_5b6b77
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 09Ch]
push ecx
lea edx, [esp + 094h]
push edx
lea eax, [esp + 094h]
push eax
lea ecx, [esp + 08Ch]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 084h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 07Ch]
push edx
lea eax, [esp + 07Ch]
push eax
lea ecx, [esp + 074h]
push ecx
lea edx, [esp + 074h]
push edx
lea eax, [esp + 06Ch]
push eax
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 064h]
push edx
lea eax, [esp + 064h]
push eax
lea ecx, [esp + 0E8h]
push ecx
lea edx, [esp + 012Ch]
push offset aSDDDDDDDDDDDDD
push edx
call near ptr sscanf
mov edi, eax
lea eax, [esp + 0F4h]
push ebx
push eax
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov esi, eax
lea eax, [edi - 1]
cdq
sub eax, edx
sar eax, 1
add esp, 054h
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esi + 02D0h], al
jbe near ptr loc_5b6d04
mov edi, 0FFFFFD48h
lea eax, [esi + 02B8h]
lea ecx, [esp + 02Ch]
sub edi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5b6b50:
mov dl, byte ptr [ecx - 4]
mov byte ptr [eax - 8], dl
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov byte ptr [eax + 8], bl
mov byte ptr [eax + 010h], bl
movzx ebp, byte ptr [esi + 02D0h]
add ecx, 010h
inc eax
lea edx, [edi + eax*1]
cmp edx, ebp
jl short loc_5b6b50
jmp near ptr loc_5b6d00
loc_5b6b77:
cmp ebp, 3
jne near ptr loc_5b6d04
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 0A4h]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0128h]
push edx
lea eax, [esp + 016Ch]
push offset aSDDDDDDDDDDD_0
push eax
call near ptr sscanf
lea ecx, [esp + 0134h]
push ebx
push ecx
mov edi, eax
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov esi, eax
lea eax, [edi - 1]
cdq
and edx, ebp
add esp, 094h
add eax, edx
sar eax, 2
db 03Ah,0C3h ; cmp al, bl
mov byte ptr [esi + 02D0h], al
jbe short loc_5b6d04
mov edi, 0FFFFFD48h
lea eax, [esi + 02B8h]
lea ecx, [esp + 02Ch]
sub edi, esi
loc_5b6cd8:
mov dl, byte ptr [ecx - 4]
mov byte ptr [eax - 8], dl
mov dl, byte ptr [ecx]
mov byte ptr [eax], dl
mov dl, byte ptr [ecx + 4]
mov byte ptr [eax + 8], dl
mov dl, byte ptr [ecx + 8]
mov byte ptr [eax + 010h], dl
movzx ebp, byte ptr [esi + 02D0h]
inc eax
lea edx, [eax + edi*1]
add ecx, 010h
cmp edx, ebp
jl short loc_5b6cd8
loc_5b6d00:
mov ebp, dword ptr [esp + 010h]
loc_5b6d04:
mov ecx, dword ptr [esp + 018h]
push 0400h
lea eax, [esp + 0ECh]
push eax
push ecx
call near ptr _ZN8CFileMgr8ReadLineEiPci
add esp, 0Ch
test al, al
jne near ptr loc_5b68e0
mov esi, dword ptr [esp + 018h]
pop edi
loc_5b6d2b:
push esi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop esi
pop ebp
pop ebx
add esp, 04D8h
ret
db 090h,090h
.text ends
end
