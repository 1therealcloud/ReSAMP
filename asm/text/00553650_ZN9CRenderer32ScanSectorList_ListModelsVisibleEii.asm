.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CEntity9IsVisibleEv:near
extern sub_553540:near
extern unk_b76854:byte
public _ZN9CRenderer32ScanSectorList_ListModelsVisibleEii
public loc_553670
public loc_553680
public loc_5536a9
public loc_5536c3
public loc_5536c7
.text segment byte public use32 'CODE'
_ZN9CRenderer32ScanSectorList_ListModelsVisibleEii:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
push eax
push ecx
call near ptr sub_553540
add esp, 8
mov ebx, offset PC_Scratch
mov ebp, 5
loc_553670:
mov eax, dword ptr [ebx]
test eax, eax
je short loc_5536c7
mov edi, dword ptr [eax]
add ebx, 4
test edi, edi
je short loc_5536c7
nop
loc_553680:
mov esi, dword ptr [edi]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov edi, dword ptr [edi + 4]
je short loc_5536c3
mov word ptr [esi + 02Ch], ax
mov al, byte ptr [esi + 02Fh]
mov ecx, dword ptr ds:[_ZN5CGame8currAreaE]
movzx edx, al
cmp edx, ecx
je short loc_5536a9
cmp al, 0Dh
jne short loc_5536c3
loc_5536a9:
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
je short loc_5536c3
mov eax, dword ptr ds:[unk_b76854]
mov dword ptr [eax], esi
add eax, 4
mov dword ptr ds:[unk_b76854], eax
loc_5536c3:
test edi, edi
jne short loc_553680
loc_5536c7:
dec ebp
jne short loc_553670
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
