.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znaj:near
extern __imp__CoCreateInstance@20:byte
extern __imp__MultiByteToWideChar@24:byte
extern rclsid:byte
extern riid:byte
extern unk_887a1c:byte
public RetrievePathFromShortcutFile
public loc_4f313f
public loc_4f318c
public loc_4f3197
.text segment byte public use32 'CODE'
RetrievePathFromShortcutFile:
sub esp, 0350h
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset riid
push 1
push 0
push offset rclsid
call dword ptr ds:[__imp__CoCreateInstance@20]
test eax, eax
jl short loc_4f318c
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr [eax]
lea edx, [esp + 4]
push edx
push offset unk_887a1c
push eax
call dword ptr [ecx]
test eax, eax
jge short loc_4f313f
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
xor eax, eax
add esp, 0350h
ret 4
loc_4f313f:
mov eax, dword ptr [esp + 0354h]
push 0104h
lea edx, [esp + 014Ch]
push edx
push -1
push eax
push 0
push 0
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
push 0
lea edx, [esp + 014Ch]
push edx
push eax
call dword ptr [ecx + 014h]
test eax, eax
jge short loc_4f3197
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
loc_4f318c:
xor eax, eax
add esp, 0350h
ret 4
loc_4f3197:
push esi
push edi
push 0104h
call near ptr _Znaj
add esp, 4
push 1
lea edx, [esp + 014h]
push edx
mov esi, eax
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax]
push 0104h
push esi
push eax
call dword ptr [ecx + 0Ch]
mov edi, eax
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 8]
xor eax, eax
test edi, edi
setl al
pop edi
dec eax
and eax, esi
pop esi
add esp, 0350h
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
