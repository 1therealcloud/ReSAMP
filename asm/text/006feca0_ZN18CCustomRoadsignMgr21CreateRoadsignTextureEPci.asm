.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _ZN18CCustomRoadsignMgr11pCharsetTexE:byte
extern _renderRoadsignText:near
extern strncpy:near
public _ZN18CCustomRoadsignMgr21CreateRoadsignTextureEPci
public loc_6fecdd
public loc_6fece5
public loc_6fed0c
public loc_6fed1d
.text segment byte public use32 'CODE'
_ZN18CCustomRoadsignMgr21CreateRoadsignTextureEPci:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
push 0504h
push 020h
lea eax, [edi*8]
push 010h
push eax
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je short loc_6fecdd
mov ecx, dword ptr ds:[_ZN18CCustomRoadsignMgr11pCharsetTexE]
mov eax, dword ptr [ecx]
test eax, eax
jne short loc_6fece5
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_6fecdd:
pop edi
xor eax, eax
pop esi
add esp, 0Ch
ret
loc_6fece5:
push ebx
mov ebx, dword ptr [esp + 01Ch]
push esi
push 0
push eax
push edi
push ebx
call near ptr _renderRoadsignText
add esp, 014h
test al, al
push esi
je short loc_6fed0c
call near ptr _Z15RwTextureCreateP8RwRaster
mov edi, eax
add esp, 4
test edi, edi
jne short loc_6fed1d
push esi
loc_6fed0c:
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
pop ebx
pop edi
xor eax, eax
pop esi
add esp, 0Ch
ret
loc_6fed1d:
xor edx, edx
push 0Ah
mov dword ptr [esp + 011h], edx
lea eax, [esp + 010h]
mov dword ptr [esp + 015h], edx
push ebx
push eax
mov byte ptr [esp + 018h], 0
mov word ptr [esp + 021h], dx
call near ptr strncpy
lea ecx, [esp + 018h]
push ecx
push edi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 014h
pop ebx
mov byte ptr [edi + 050h], 2
mov eax, edi
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
