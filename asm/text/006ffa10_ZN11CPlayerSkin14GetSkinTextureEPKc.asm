.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RtBMPImageRead:near
extern _Z13RwTextureReadPKcS0_:near
extern _Z14RwImageDestroyP7RwImage:near
extern _Z14RwRasterCreateiiii:near
extern _Z15RwTextureCreateP8RwRaster:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _Z20RwRasterSetFromImageP8RwRasterP7RwImage:near
extern _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_:near
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
extern _ZN11CPlayerSkin9m_txdSlotE:byte
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aModelsGenericP:byte
extern aSkinsS_bmp:byte
extern gString:byte
extern sprintf:near
extern unk_8725f0:byte
public _ZN11CPlayerSkin14GetSkinTextureEPKc
public loc_6ffa64
public loc_6ffa6a
public loc_6ffafb
public loc_6ffb03
public loc_6ffb1f
.text segment byte public use32 'CODE'
_ZN11CPlayerSkin14GetSkinTextureEPKc:
sub esp, 010h
push ebx
push ebp
push esi
push edi
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
mov eax, dword ptr ds:[_ZN11CPlayerSkin9m_txdSlotE]
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
mov ebx, dword ptr [esp + 028h]
push 0
push ebx
call near ptr _Z13RwTextureReadPKcS0_
add esp, 0Ch
mov ebp, eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
test ebp, ebp
jne near ptr loc_6ffb1f
mov edi, offset unk_8725f0
mov esi, ebx
mov ecx, 5
xor edx, edx
repe cmpsb
je short loc_6ffa64
cmp byte ptr [ebx], 0
je short loc_6ffa64
push ebx
push offset aSkinsS_bmp
jmp short loc_6ffa6a
loc_6ffa64:
push ebx
push offset aModelsGenericP
loc_6ffa6a:
push offset gString
call near ptr sprintf
add esp, 0Ch
push offset gString
call near ptr _RtBMPImageRead
mov edi, eax
add esp, 4
test edi, edi
je near ptr loc_6ffb1f
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 028h]
push eax
push 4
push edi
call near ptr _Z23RwImageFindRasterFormatP7RwImageiPiS1_S1_S1_
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
push ecx
mov ecx, dword ptr [esp + 038h]
push edx
push eax
push ecx
call near ptr _Z14RwRasterCreateiiii
mov esi, eax
push edi
push esi
call near ptr _Z20RwRasterSetFromImageP8RwRasterP7RwImage
push esi
call near ptr _Z15RwTextureCreateP8RwRaster
mov esi, eax
push ebx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
mov byte ptr [esi + 050h], 2
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr ds:[_ZN11CPlayerSkin9m_txdSlotE]
mov bl, byte ptr [eax + edx*1]
add esp, 03Ch
test bl, bl
jns short loc_6ffafb
xor eax, eax
jmp short loc_6ffb03
loc_6ffafb:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_6ffb03:
mov edx, dword ptr [eax]
push esi
push edx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
push edi
call near ptr _Z14RwImageDestroyP7RwImage
add esp, 0Ch
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_6ffb1f:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
