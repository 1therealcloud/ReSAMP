.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatFXGetConstData:near
extern _MatFXGetData:near
extern _RwEngineInstance:byte
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags:near
extern __rpMatFXSetupDualRenderState:near
extern unk_c9ab74:byte
extern unk_c9ab80:byte
public _MatFXMaterialCopy
public loc_810d3f
public loc_810d8a
public loc_810db1
public loc_810dca
public loc_810e29
public loc_810e3c
public loc_810ea9
public loc_810eb0
public loc_810ec3
public loc_810ee9
public loc_810f01
public loc_810f22
public loc_810f30
public loc_810f3e
public loc_810f40
public loc_810f59
public loc_810f86
public loc_810f9e
public loc_810fad
public loc_810fce
public loc_810fd6
public loc_810ff7
public loc_811005
public loc_811013
public loc_811015
public loc_81104c
public loc_811061
public loc_811092
public loc_8110af
public loc_8110be
public loc_8110d1
public loc_8110f2
public loc_8110ff
public loc_811103
public loc_81111e
public loc_811125
public loc_811134
.text segment byte public use32 'CODE'
_MatFXMaterialCopy:
mov eax, dword ptr ds:[unk_c9ab74]
sub esp, 034h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 048h]
mov ebx, dword ptr [eax + edi*1]
test ebx, ebx
jne short loc_810d3f
pop edi
pop esi
xor eax, eax
pop ebx
add esp, 034h
ret
loc_810d3f:
mov ecx, dword ptr [esp + 044h]
mov esi, dword ptr [eax + ecx*1]
test esi, esi
jne short loc_810d8a
mov edx, dword ptr ds:[unk_c9ab80]
mov eax, dword ptr ds:[_RwEngineInstance]
push 030120h
push edx
call dword ptr [eax + 0144h]
mov esi, eax
add esp, 8
xor eax, eax
test esi, esi
db 0Fh,084h,0AEh,03h,00h,00h ; je 0x81111e
mov edx, dword ptr [esp + 044h]
mov ecx, 0Dh
mov edi, esi
rep stosd
mov ecx, dword ptr ds:[unk_c9ab74]
mov edi, dword ptr [esp + 048h]
mov dword ptr [ecx + edx*1], esi
loc_810d8a:
mov eax, dword ptr [ebx + 030h]
mov ecx, dword ptr [esp + 044h]
push ebp
push eax
push ecx
call near ptr _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags
add esp, 8
lea ebp, [esi + 4]
sub ebx, esi
mov dword ptr [esp + 034h], ebp
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 038h], 2
loc_810db1:
mov eax, dword ptr [ebx + ebp*1 + 010h]
mov esi, 4
dec eax
cmp eax, esi
db 0Fh,087h,040h,03h,00h,00h ; ja 0x811103
db 0FFh,024h,085h,034h,011h,081h,00h ; jmp dword ptr [eax*4 + 0x811134]
loc_810dca:
push 1
push edi
call near ptr _MatFXGetConstData
mov esi, dword ptr [eax]
push 1
push edi
call near ptr _MatFXGetConstData
fld dword ptr [eax + 0Ch]
mov edx, dword ptr [esp + 058h]
push 1
fchs
fstp dword ptr [esp + 048h]
push edx
call near ptr _MatFXGetData
fld dword ptr [esp + 04Ch]
mov dword ptr [eax], esi
mov eax, dword ptr [esp + 060h]
fchs
fstp dword ptr [esp + 04Ch]
push 1
push eax
call near ptr _MatFXGetData
mov ecx, dword ptr [esp + 054h]
add esp, 020h
mov dword ptr [eax + 0Ch], ecx
mov edx, dword ptr [ebx + ebp*1]
mov dword ptr [ebp], edx
mov eax, dword ptr [ebx + ebp*1 + 4]
mov dword ptr [ebp + 4], eax
mov eax, edx
test eax, eax
je short loc_810e29
inc dword ptr [eax + 054h]
loc_810e29:
mov eax, dword ptr [ebp + 4]
test eax, eax
je near ptr loc_811103
inc dword ptr [eax + 054h]
jmp near ptr loc_811103
loc_810e3c:
push 2
push edi
call near ptr _MatFXGetConstData
mov esi, dword ptr [eax + 4]
push 2
push edi
call near ptr _MatFXGetConstData
mov ecx, dword ptr [eax]
push 2
push edi
mov dword ptr [esp + 04Ch], ecx
call near ptr _MatFXGetConstData
fld dword ptr [eax + 8]
push 2
push edi
fstp dword ptr [esp + 060h]
call near ptr _MatFXGetConstData
mov edx, dword ptr [eax + 0Ch]
add esp, 020h
test esi, esi
mov dword ptr [esp + 03Ch], edx
je short loc_810eb0
mov eax, dword ptr [esp + 048h]
push 2
push eax
call near ptr _MatFXGetData
mov edx, dword ptr [esi + 054h]
add esp, 8
mov edi, eax
inc edx
mov dword ptr [esi + 054h], edx
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_810ea9
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [edi + 4], 0
loc_810ea9:
mov dword ptr [edi + 4], esi
mov edi, dword ptr [esp + 04Ch]
loc_810eb0:
mov ecx, dword ptr ds:[unk_c9ab74]
mov edx, dword ptr [esp + 048h]
xor bl, bl
mov edx, dword ptr [ecx + edx*1]
mov byte ptr [esp + 014h], bl
loc_810ec3:
mov ecx, dword ptr [esp + 014h]
mov esi, 2
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_810f22
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_810ec3
xor eax, eax
loc_810ee9:
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax], edx
mov eax, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov edx, dword ptr [eax + ecx*1]
mov byte ptr [esp + 018h], bl
loc_810f01:
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_810f30
inc bl
cmp bl, 2
mov byte ptr [esp + 018h], bl
jb short loc_810f01
jmp short loc_810f3e
loc_810f22:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_810ee9
loc_810f30:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_810f40
loc_810f3e:
xor eax, eax
loc_810f40:
mov edx, dword ptr [esp + 03Ch]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov edx, dword ptr [eax + ecx*1]
mov byte ptr [esp + 01Ch], bl
loc_810f59:
mov ecx, dword ptr [esp + 01Ch]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_810f86
inc bl
cmp bl, 2
mov byte ptr [esp + 01Ch], bl
jb short loc_810f59
mov eax, dword ptr [esp + 040h]
xor edx, edx
mov dword ptr [edx + 8], eax
jmp near ptr loc_8110ff
loc_810f86:
mov eax, dword ptr [esp + 040h]
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea edx, [edx + ecx*8]
mov dword ptr [edx + 8], eax
jmp near ptr loc_8110ff
loc_810f9e:
mov ecx, dword ptr ds:[unk_c9ab74]
xor bl, bl
mov byte ptr [esp + 020h], bl
mov ecx, dword ptr [ecx + edi*1]
loc_810fad:
mov edx, dword ptr [esp + 020h]
mov eax, edx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [ecx + eax*8 + 014h], esi
je short loc_810ff7
inc bl
cmp bl, 2
mov byte ptr [esp + 020h], bl
jb short loc_810fad
xor eax, eax
loc_810fce:
mov edi, dword ptr [eax]
xor bl, bl
mov byte ptr [esp + 024h], bl
loc_810fd6:
mov edx, dword ptr [esp + 024h]
mov eax, edx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [ecx + eax*8 + 014h], esi
je short loc_811005
inc bl
cmp bl, 2
mov byte ptr [esp + 024h], bl
jb short loc_810fd6
jmp short loc_811013
loc_810ff7:
and edx, 0FFh
lea edx, [edx + edx*2]
lea eax, [ecx + edx*8]
jmp short loc_810fce
loc_811005:
and edx, 0FFh
lea edx, [edx + edx*2]
lea eax, [ecx + edx*8]
jmp short loc_811015
loc_811013:
xor eax, eax
loc_811015:
mov ebx, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 8]
test edi, edi
je short loc_811061
mov eax, dword ptr [esp + 048h]
push 4
push eax
call near ptr _MatFXGetData
mov edx, dword ptr [edi + 054h]
add esp, 8
mov esi, eax
inc edx
mov dword ptr [edi + 054h], edx
mov eax, dword ptr [esi]
test eax, eax
je short loc_81104c
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_81104c:
push 2
push esi
mov dword ptr [esi], edi
call near ptr __rpMatFXSetupDualRenderState
push 1
push esi
call near ptr __rpMatFXSetupDualRenderState
add esp, 010h
loc_811061:
mov ecx, dword ptr [esp + 048h]
push 4
push ecx
call near ptr _MatFXGetData
mov esi, eax
push 0Ah
push esi
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], ebp
call near ptr __rpMatFXSetupDualRenderState
push 0Bh
push esi
call near ptr __rpMatFXSetupDualRenderState
mov ebp, dword ptr [esp + 04Ch]
mov edi, dword ptr [esp + 064h]
add esp, 018h
jmp short loc_8110ff
loc_811092:
mov esi, 5
push esi
push edi
call near ptr _MatFXGetConstData
lea edx, [esp + 034h]
add esp, 8
test edx, edx
je short loc_8110af
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
loc_8110af:
lea edx, [esp + 030h]
test edx, edx
je short loc_8110be
mov eax, dword ptr [eax + 4]
mov dword ptr [esp + 030h], eax
loc_8110be:
mov ecx, dword ptr ds:[unk_c9ab74]
mov edx, dword ptr [esp + 048h]
xor bl, bl
mov edx, dword ptr [ecx + edx*1]
mov byte ptr [esp + 028h], bl
loc_8110d1:
mov ecx, dword ptr [esp + 028h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_811125
inc bl
cmp bl, 2
mov byte ptr [esp + 028h], bl
jb short loc_8110d1
xor eax, eax
loc_8110f2:
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax], edx
mov dword ptr [eax + 4], ecx
loc_8110ff:
mov ebx, dword ptr [esp + 010h]
loc_811103:
mov eax, dword ptr [esp + 038h]
add ebp, 018h
dec eax
mov dword ptr [esp + 034h], ebp
mov dword ptr [esp + 038h], eax
db 0Fh,085h,098h,0FCh,0FFh,0FFh ; jne 0x810db1
mov eax, dword ptr [esp + 048h]
pop ebp
loc_81111e:
pop edi
pop esi
pop ebx
add esp, 034h
ret
loc_811125:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_8110f2
db 090h
loc_811134:
dd offset loc_810dca
db 03Ch,0Eh,081h,00h,03h,011h,081h,00h,09Eh,0Fh,081h,00h,092h,010h,081h,00h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
