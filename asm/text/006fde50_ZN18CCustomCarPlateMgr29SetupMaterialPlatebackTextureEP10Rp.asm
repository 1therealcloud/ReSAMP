.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture:near
extern _ZN8CWeather13WeatherRegionE:byte
extern _texPlateback1:byte
public _ZN18CCustomCarPlateMgr29SetupMaterialPlatebackTextureEP10RpMaterialh
public loc_6fde72
public loc_6fde76
public loc_6fde78
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr29SetupMaterialPlatebackTextureEP10RpMaterialh:
mov al, byte ptr [esp + 8]
cmp al, 0FFh
jne short loc_6fde78
movsx eax, word ptr ds:[_ZN8CWeather13WeatherRegionE]
cmp eax, 1
je short loc_6fde76
cmp eax, 2
jle short loc_6fde72
cmp eax, 4
jg short loc_6fde72
mov al, 1
jmp short loc_6fde78
loc_6fde72:
xor al, al
jmp short loc_6fde78
loc_6fde76:
mov al, 2
loc_6fde78:
movzx eax, al
mov ecx, dword ptr [eax*4 + _texPlateback1]
push esi
mov esi, dword ptr [esp + 8]
push ecx
push esi
call near ptr _Z20RpMaterialSetTextureP10RpMaterialP9RwTexture
add esp, 8
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
