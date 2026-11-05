.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwD3D9CheckValidCameraTextureFormat:near
extern __rwD3D9CheckValidTextureFormat:near
extern colorDepth:byte
extern unk_85c674:byte
extern unk_b4e7e2:byte
extern unk_c9befc:byte
extern unk_c9bf3c:byte
extern unk_c9c048:byte
public __rwD3D9CheckValid??Texture
public loc_4cc1ef
public loc_4cc21e
public loc_4cc226
public loc_4cc22c
public loc_4cc238
public loc_4cc254
public loc_4cc268
public loc_4cc2a1
public loc_4cc2dd
public loc_4cc2fa
public loc_4cc31a
public loc_4cc320
public loc_4cc338
public loc_4cc351
public loc_4cc361
public loc_4cc380
public loc_4cc38a
public loc_4cc3c6
public loc_4cc3f9
public loc_4cc431
public loc_4cc447
public loc_4cc44c
public loc_4cc474
public loc_4cc4a0
public loc_4cc4aa
public loc_4cc4c5
public loc_4cc4d5
public loc_4cc4e5
public loc_4cc4ea
public loc_4cc518
public loc_4cc531
public loc_4cc54c
public loc_4cc556
public loc_4cc55c
.text segment byte public use32 'CODE'
__rwD3D9CheckValid??Texture:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 0Ch]
and esi, 0FF00h
cmp eax, 5
db 0Fh,087h,06Eh,03h,00h,00h ; ja 0x4cc556
db 0FFh,024h,085h,05Ch,0C5h,04Ch,00h ; jmp dword ptr [eax*4 + 0x4cc55c]
loc_4cc1ef:
test esi, 0F00h
jne short loc_4cc254
test esi, 02000h
je short loc_4cc238
push 029h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_4cc226
mov al, byte ptr ds:[unk_c9bf3c]
test al, al
jns short loc_4cc21e
or esi, 0500h
jmp short loc_4cc22c
loc_4cc21e:
or esi, 0600h
jmp short loc_4cc22c
loc_4cc226:
and esi, 0FFFFDFFFh
loc_4cc22c:
test esi, 02000h
jne near ptr loc_4cc556
loc_4cc238:
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_4cc320
or esi, 0500h
mov eax, esi
pop esi
ret
loc_4cc254:
test esi, 04000h
je short loc_4cc268
and esi, 0FFFFBFFFh
or esi, 02000h
loc_4cc268:
test esi, 02000h
je near ptr loc_4cc2fa
push 029h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_4cc2a1
mov eax, esi
and eax, 0F00h
cmp eax, 0500h
jne near ptr loc_4cc556
mov al, byte ptr ds:[unk_c9bf3c]
test al, al
js near ptr loc_4cc556
loc_4cc2a1:
mov eax, dword ptr ds:[colorDepth]
and esi, 0FFFFDFFFh
mov ecx, esi
and ecx, 0F00h
cmp ecx, 0600h
jne short loc_4cc2dd
cmp eax, 010h
jle near ptr loc_4cc351
push 016h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_4cc351
or esi, 0600h
mov eax, esi
pop esi
ret
loc_4cc2dd:
cmp eax, 010h
jle short loc_4cc31a
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_4cc31a
or esi, 0500h
mov eax, esi
pop esi
ret
loc_4cc2fa:
mov eax, esi
and eax, 0F00h
cmp eax, 0500h
jne short loc_4cc338
push 015h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
jne near ptr loc_4cc556
loc_4cc31a:
and esi, 0FFFFFAFFh
loc_4cc320:
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je short loc_4cc380
or esi, 0300h
mov eax, esi
pop esi
ret
loc_4cc338:
cmp eax, 0600h
jne short loc_4cc361
push 016h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
jne near ptr loc_4cc556
loc_4cc351:
and esi, 0FFFFFBFFh
or esi, 0200h
mov eax, esi
pop esi
ret
loc_4cc361:
cmp eax, 0300h
jne short loc_4cc38a
push 01Ah
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
jne near ptr loc_4cc556
and esi, 0FFFFFDFFh
loc_4cc380:
or esi, 0100h
mov eax, esi
pop esi
ret
loc_4cc38a:
cmp eax, 0400h
jne near ptr loc_4cc556
push 032h
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
jne near ptr loc_4cc556
push 016h
and esi, 0FFFFFBFFh
call near ptr __rwD3D9CheckValidTextureFormat
add esp, 4
test eax, eax
je near ptr loc_4cc4a0
or esi, 016h
mov eax, esi
pop esi
ret
loc_4cc3c6:
mov ecx, esi
and ecx, 0F00h
jne short loc_4cc3f9
cmp dword ptr ds:[unk_c9befc], 010h
je near ptr loc_4cc4a0
push 016h
call near ptr __rwD3D9CheckValidCameraTextureFormat
add esp, 4
test eax, eax
je near ptr loc_4cc4a0
or esi, 0600h
mov eax, esi
pop esi
ret
loc_4cc3f9:
mov edx, esi
shr edx, 8
and edx, 0Fh
movzx eax, byte ptr [edx*8 + unk_85c674]
cmp dword ptr ds:[unk_c9befc], 010h
jne near ptr loc_4cc4aa
cmp eax, 020h
jne short loc_4cc44c
cmp ecx, 0500h
jne short loc_4cc431
and esi, 0FFFFFBFFh
or esi, 0300h
jmp short loc_4cc44c
loc_4cc431:
cmp ecx, 0600h
jne short loc_4cc447
and esi, 0FFFFFBFFh
or esi, 0200h
jmp short loc_4cc44c
loc_4cc447:
mov esi, 0200h
loc_4cc44c:
mov eax, esi
and eax, 0F00h
cmp eax, 0300h
jne short loc_4cc474
push 01Ah
call near ptr __rwD3D9CheckValidCameraTextureFormat
add esp, 4
test eax, eax
jne short loc_4cc474
and esi, 0FFFFFDFFh
or esi, 0100h
loc_4cc474:
mov ecx, esi
and ecx, 0F00h
cmp ecx, 0100h
jne near ptr loc_4cc556
push 019h
call near ptr __rwD3D9CheckValidCameraTextureFormat
add esp, 4
test eax, eax
jne near ptr loc_4cc556
and esi, 0FFFFFEFFh
loc_4cc4a0:
or esi, 0200h
mov eax, esi
pop esi
ret
loc_4cc4aa:
cmp eax, 010h
jne short loc_4cc4ea
cmp ecx, 0300h
jne short loc_4cc4c5
and esi, 0FFFFFDFFh
or esi, 0500h
jmp short loc_4cc4ea
loc_4cc4c5:
cmp ecx, 0100h
jne short loc_4cc4d5
or esi, 0500h
jmp short loc_4cc4ea
loc_4cc4d5:
cmp ecx, 0200h
jne short loc_4cc4e5
or esi, 0600h
jmp short loc_4cc4ea
loc_4cc4e5:
mov esi, 0600h
loc_4cc4ea:
mov edx, esi
and edx, 0F00h
cmp edx, 0500h
jne short loc_4cc556
push 015h
call near ptr __rwD3D9CheckValidCameraTextureFormat
add esp, 4
test eax, eax
jne short loc_4cc556
and esi, 0FFFFFEFFh
or esi, 0600h
mov eax, esi
pop esi
ret
loc_4cc518:
test esi, 0F00h
jne short loc_4cc556
mov eax, dword ptr ds:[unk_c9c048]
movzx esi, word ptr [eax*4 + unk_b4e7e2]
mov eax, esi
pop esi
ret
loc_4cc531:
test esi, 0F00h
jne short loc_4cc556
mov eax, dword ptr ds:[unk_c9befc]
cmp eax, 010h
jne short loc_4cc54c
mov esi, 0700h
mov eax, esi
pop esi
ret
loc_4cc54c:
cmp eax, 020h
jne short loc_4cc556
mov esi, 0900h
loc_4cc556:
mov eax, esi
pop esi
ret
db 08Bh,0FFh
loc_4cc55c:
dd offset loc_4cc1ef
db 031h,0C5h,04Ch,00h,018h,0C5h,04Ch,00h,056h,0C5h,04Ch,00h,0EFh,0C1h,04Ch,00h
db 0C6h,0C3h,04Ch,00h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
