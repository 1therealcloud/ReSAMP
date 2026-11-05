.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LibFileName:byte
extern ProcName:byte
extern __imp__FreeLibrary@4:byte
extern __imp__GetProcAddress@8:byte
extern __imp__LoadLibraryA@4:byte
extern _wmvcoreLoaded:byte
extern hWmvcore:byte
public _loadWmvcore
public loc_502bc4
public loc_502bdd
public loc_502be1
public loc_502beb
.text segment byte public use32 'CODE'
_loadWmvcore:
push ecx
mov eax, dword ptr ds:[_wmvcoreLoaded]
test eax, eax
jne short loc_502bdd
push offset LibFileName
call dword ptr ds:[__imp__LoadLibraryA@4]
cmp eax, -1
mov dword ptr ds:[hWmvcore], eax
je short loc_502beb
push offset ProcName
push eax
call dword ptr ds:[__imp__GetProcAddress@8]
test eax, eax
mov dword ptr ds:[_wmvcoreLoaded], eax
jne short loc_502bc4
mov eax, dword ptr ds:[hWmvcore]
push eax
call dword ptr ds:[__imp__FreeLibrary@4]
xor al, al
pop ecx
ret
loc_502bc4:
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push 0
push 0
call eax
test eax, eax
jl short loc_502be1
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_502bdd:
mov al, 1
pop ecx
ret
loc_502be1:
mov dword ptr ds:[_wmvcoreLoaded], 0
loc_502beb:
xor al, al
pop ecx
ret
db 090h
.text ends
end
