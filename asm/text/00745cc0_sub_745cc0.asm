.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GcurSelVM:byte
extern GetVideoModeStringArray_:near
extern Resolutions:near
extern _Z24RwEngineGetNumVideoModesv:near
extern _Z27RwEngineGetCurrentVideoModev:near
extern __imp__GetDlgItem@8:byte
extern __imp__SendMessageA@16:byte
extern __imp__SetFocus@4:byte
extern monitorCount:byte
extern subsystemInfo:byte
extern uiAdapter:byte
extern unk_ba6820:byte
public sub_745cc0
public loc_745d00
public loc_745d22
public loc_745d70
public loc_745d8f
public loc_745d97
public loc_745da1
.text segment byte public use32 'CODE'
sub_745cc0:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[__imp__GetDlgItem@8]
mov esi, eax
push 03E8h
push esi
call edi
push 03E9h
push esi
mov ebp, eax
call edi
mov edi, dword ptr ds:[__imp__SendMessageA@16]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr ds:[monitorCount]
xor esi, esi
test eax, eax
jle short loc_745d22
mov ebx, offset subsystemInfo
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_745d00:
push ebx
push 0
push 0143h
push ebp
call edi
push esi
push esi
push 0151h
push ebp
call edi
mov eax, dword ptr ds:[monitorCount]
inc esi
add ebx, 050h
cmp esi, eax
jl short loc_745d00
loc_745d22:
mov eax, dword ptr ds:[uiAdapter]
push 0
push eax
push 014Eh
push ebp
call edi
mov ebx, dword ptr [esp + 010h]
call near ptr Resolutions
call near ptr GetVideoModeStringArray_
mov esi, eax
cmp dword ptr ds:[GcurSelVM], -1
jne short loc_745d97
call near ptr _Z24RwEngineGetNumVideoModesv
mov ecx, dword ptr ds:[unk_ba6820]
cmp ecx, eax
jge short loc_745d97
cmp dword ptr [esi + ecx*4], 0
je short loc_745d97
xor esi, esi
call near ptr _Z24RwEngineGetNumVideoModesv
test eax, eax
jle short loc_745da1
jmp short loc_745d70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_745d70:
push 0
push esi
push 0150h
push ebx
call edi
cmp eax, dword ptr ds:[unk_ba6820]
je short loc_745d8f
inc esi
call near ptr _Z24RwEngineGetNumVideoModesv
cmp esi, eax
jl short loc_745d70
jmp short loc_745da1
loc_745d8f:
mov dword ptr ds:[GcurSelVM], esi
jmp short loc_745da1
loc_745d97:
call near ptr _Z27RwEngineGetCurrentVideoModev
mov dword ptr ds:[GcurSelVM], eax
loc_745da1:
mov ecx, dword ptr ds:[GcurSelVM]
push 0
push ecx
push 014Eh
push ebx
call edi
push ebp
call dword ptr ds:[__imp__SetFocus@4]
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h
.text ends
end
