.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatFXMaterialDataClean:near
extern _RwEngineInstance:byte
extern __rpMatFXSetupDualRenderState:near
extern unk_c9ab74:byte
extern unk_c9ab80:byte
public _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags
public loc_811ccb
public loc_811cde
public loc_811ce7
public loc_811d00
public loc_811d0e
public loc_811d1c
public loc_811d31
public loc_811d48
public loc_811d69
public loc_811d77
public loc_811d81
public loc_811d9b
public loc_811dba
public loc_811dbc
public loc_811ddd
public loc_811de0
public loc_811de4
.text segment byte public use32 'CODE'
_Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags:
mov eax, dword ptr ds:[unk_c9ab74]
push ebp
mov ebp, dword ptr [esp + 8]
push esi
push edi
mov esi, dword ptr [eax + ebp*1]
test esi, esi
jne short loc_811ccb
mov ecx, dword ptr ds:[unk_c9ab80]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030120h
push ecx
call dword ptr [edx + 0144h]
mov esi, eax
add esp, 8
xor eax, eax
test esi, esi
db 0Fh,084h,026h,01h,00h,00h ; je 0x811de0
mov ecx, 0Dh
mov edi, esi
rep stosd
mov eax, dword ptr ds:[unk_c9ab74]
mov dword ptr [eax + ebp*1], esi
loc_811ccb:
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_811cde
mov eax, dword ptr [esi + 030h]
test eax, eax
je short loc_811ce7
cmp eax, edi
je short loc_811ce7
loc_811cde:
push esi
call near ptr _MatFXMaterialDataClean
add esp, 4
loc_811ce7:
mov dword ptr [esi + 030h], edi
dec edi
mov eax, 5
push ebx
cmp edi, eax
db 0Fh,087h,0E4h,00h,00h,00h ; ja 0x811ddd
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x811de4]
dd offset loc_811de4
loc_811d00:
pop ebx
mov dword ptr [esi + 014h], 1
pop edi
mov eax, ebp
pop esi
pop ebp
ret
loc_811d0e:
pop ebx
mov dword ptr [esi + 014h], 2
pop edi
mov eax, ebp
pop esi
pop ebp
ret
loc_811d1c:
pop ebx
mov dword ptr [esi + 014h], 1
mov dword ptr [esi + 02Ch], 2
pop edi
mov eax, ebp
pop esi
pop ebp
ret
loc_811d31:
mov edi, 4
xor bl, bl
mov dword ptr [esi + 014h], edi
mov ecx, dword ptr ds:[unk_c9ab74]
mov byte ptr [esp + 014h], bl
mov edx, dword ptr [ecx + ebp*1]
loc_811d48:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], edi
je short loc_811d69
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_811d48
jmp short loc_811dba
loc_811d69:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea esi, [edx + ecx*8]
jmp short loc_811dbc
loc_811d77:
pop ebx
mov dword ptr [esi + 014h], eax
pop edi
mov eax, ebp
pop esi
pop ebp
ret
loc_811d81:
mov edi, 4
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 02Ch], edi
mov edx, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov edx, dword ptr [edx + ebp*1]
mov byte ptr [esp + 014h], bl
loc_811d9b:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], edi
je short loc_811d69
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_811d9b
loc_811dba:
xor esi, esi
loc_811dbc:
push 0Ah
mov dword ptr [esi + 8], 6
push esi
mov dword ptr [esi + 4], 5
call near ptr __rpMatFXSetupDualRenderState
push 0Bh
push esi
call near ptr __rpMatFXSetupDualRenderState
add esp, 010h
loc_811ddd:
mov eax, ebp
pop ebx
loc_811de0:
pop edi
pop esi
pop ebp
ret
loc_811de4:
dd offset loc_811d00
dd offset loc_811d0e
dd offset loc_811d1c
dd offset loc_811d31
dd offset loc_811d77
dd offset loc_811d81
nop
nop
nop
nop
.text ends
end
