.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern sub_553540:near
extern unk_b76854:byte
public _ZN9CRenderer25ScanSectorList_ListModelsEii
public loc_5535f6
public loc_553602
public loc_55362b
public loc_553630
public loc_553634
.text segment byte public use32 'CODE'
_ZN9CRenderer25ScanSectorList_ListModelsEii:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
push eax
push ecx
call near ptr sub_553540
mov esi, dword ptr ds:[unk_b76854]
add esp, 8
mov edi, offset PC_Scratch
mov ebx, 5
loc_5535f6:
mov eax, dword ptr [edi]
test eax, eax
je short loc_553634
mov ecx, dword ptr [eax]
test ecx, ecx
je short loc_553634
loc_553602:
mov eax, dword ptr [ecx]
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [eax + 02Ch], dx
mov ecx, dword ptr [ecx + 4]
je short loc_553630
mov word ptr [eax + 02Ch], dx
mov dl, byte ptr [eax + 02Fh]
movzx ebp, dl
cmp ebp, dword ptr ds:[_ZN5CGame8currAreaE]
je short loc_55362b
cmp dl, 0Dh
jne short loc_553630
loc_55362b:
mov dword ptr [esi], eax
add esi, 4
loc_553630:
test ecx, ecx
jne short loc_553602
loc_553634:
add edi, 4
dec ebx
jne short loc_5535f6
pop edi
mov dword ptr ds:[unk_b76854], esi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
