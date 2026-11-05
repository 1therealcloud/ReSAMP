.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CAEAudioChannel20ConvertFromMsToBytesEj:near
extern fZero:byte
public _ZN16CAEStaticChannel4PlayEsaf
public loc_4f0be4
public loc_4f0c0d
public loc_4f0c11
public loc_4f0c2d
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel4PlayEsaf:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 044h]
test al, al
mov bl, 1
je short loc_4f0be4
mov eax, dword ptr [esi + 064h]
test eax, eax
jne short loc_4f0c0d
loc_4f0be4:
mov ax, word ptr [esp + 0Ch]
test ax, ax
je short loc_4f0c0d
mov ecx, dword ptr [esi + 8]
movsx edx, ax
push edi
mov edi, dword ptr [ecx]
push edx
mov ecx, esi
call near ptr _ZN15CAEAudioChannel20ConvertFromMsToBytesEj
push eax
mov eax, dword ptr [esi + 8]
push eax
call dword ptr [edi + 034h]
mov byte ptr [esi + 061h], bl
pop edi
jmp short loc_4f0c11
loc_4f0c0d:
mov byte ptr [esi + 061h], 0
loc_4f0c11:
fld dword ptr [esp + 014h]
mov byte ptr [esi + 062h], bl
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4f0c2d
mov byte ptr [esi + 038h], bl
pop esi
pop ebx
ret 0Ch
loc_4f0c2d:
mov byte ptr [esi + 038h], 0
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
