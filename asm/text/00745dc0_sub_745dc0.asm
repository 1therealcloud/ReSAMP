.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GcurSelVM:byte
extern Resolutions:near
extern _Z20RwEngineSetSubSystemi:near
extern _Z27RwEngineGetCurrentVideoModev:near
extern __imp__GetDlgItem@8:byte
extern __imp__SendMessageA@16:byte
extern uiAdapter:byte
public sub_745dc0
public loc_745e3e
.text segment byte public use32 'CODE'
sub_745dc0:
push ebx
mov ebx, dword ptr ds:[__imp__GetDlgItem@8]
push ebp
push esi
push 03E8h
push edi
call ebx
push 03E9h
push edi
mov ebp, eax
call ebx
mov esi, dword ptr ds:[__imp__SendMessageA@16]
push 0
push 0
push 0147h
push ebp
call esi
cmp eax, dword ptr ds:[uiAdapter]
je short loc_745e3e
push 0
push eax
push 0150h
push ebp
call esi
push eax
mov dword ptr ds:[uiAdapter], eax
call near ptr _Z20RwEngineSetSubSystemi
add esp, 4
push 03E9h
push edi
call ebx
push 0
push 0
mov ebx, eax
push 014Bh
push ebx
call esi
call near ptr Resolutions
call near ptr _Z27RwEngineGetCurrentVideoModev
push 0
push eax
push 014Eh
push ebx
mov dword ptr ds:[GcurSelVM], eax
call esi
loc_745e3e:
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
