.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwRasterCreateiiii:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _ZN18CCustomCarPlateMgr11pCharsetTexE:byte
extern _ZN8CWeather13WeatherRegionE:byte
extern _renderLicenseplateText:near
extern _texPlatecharset:byte
public _ZN18CCustomCarPlateMgr18CreatePlateTextureEPch
public loc_6fdec5
public loc_6fdec9
public loc_6fdecb
public loc_6fdef8
public loc_6fdefd
public loc_6fdf25
public loc_6fdf2b
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr18CreatePlateTextureEPch:
push ebx
mov bl, byte ptr [esp + 0Ch]
cmp bl, 0FFh
push esi
jne short loc_6fdecb
movsx eax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
cmp eax, 1
je short loc_6fdec9
cmp eax, 2
jle short loc_6fdec5
cmp eax, 4
jg short loc_6fdec5
mov bl, 1
jmp short loc_6fdecb
loc_6fdec5:
xor bl, bl
jmp short loc_6fdecb
loc_6fdec9:
mov bl, 2
loc_6fdecb:
push 0604h
push 020h
push 010h
push 040h
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
add esp, 010h
test esi, esi
je short loc_6fdef8
mov eax, dword ptr ds:[_texPlatecharset]
mov eax, dword ptr [eax]
test eax, eax
jne short loc_6fdefd
push esi
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_6fdef8:
pop esi
xor eax, eax
pop ebx
ret
loc_6fdefd:
push edi
mov edi, dword ptr [esp + 010h]
movzx ecx, bl
mov edx, dword ptr [ecx*4 + _ZN18CCustomCarPlateMgr11pCharsetTexE]
push esi
push edx
push eax
push edi
call near ptr _renderLicenseplateText
add esp, 010h
test al, al
push esi
jne short loc_6fdf2b
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
loc_6fdf25:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_6fdf2b:
call near ptr _Z15RwTextureCreateP8RwRaster
mov esi, eax
add esp, 4
test esi, esi
je short loc_6fdf25
push edi
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
add esp, 8
pop edi
mov byte ptr [esi + 050h], 1
mov eax, esi
pop esi
pop ebx
ret
db 090h,090h,090h
.text ends
end
