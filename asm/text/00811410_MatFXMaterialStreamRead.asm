.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MatFXGetData:near
extern _RpMatFXMaterialSetBumpMapTexture:near
extern _RpMatFXMaterialSetDualBlendModes:near
extern _RwEngineInstance:byte
extern _RwErrorGet:near
extern _RwStreamReadInt32:near
extern _RwStreamReadReal:near
extern _Z10RwErrorSetP7RwError:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z19RwTextureStreamReadP8RwStream:near
extern _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags:near
extern __rpMatFXSetupDualRenderState:near
extern fOne:byte
extern unk_c9ab74:byte
extern unk_c9ab80:byte
public _MatFXMaterialStreamRead
public loc_811467
public loc_811487
public loc_81149a
public loc_811569
public loc_81156b
public loc_8115a0
public loc_8115bb
public loc_8115d3
public loc_811687
public loc_811689
public loc_8116c4
public loc_8116d0
public loc_8116e2
public loc_811703
public loc_811718
public loc_811745
public loc_811753
public loc_81176b
public loc_81181e
public loc_811820
public loc_811892
public loc_81189f
public loc_8118a9
public loc_8118ab
public loc_8118c5
public loc_8118df
public loc_8118e5
public loc_8118fd
public loc_81191e
public loc_811927
public loc_81192f
public loc_81194b
public loc_811959
.text segment byte public use32 'CODE'
_MatFXMaterialStreamRead:
sub esp, 060h
mov eax, dword ptr ds:[unk_c9ab74]
push ebx
mov ebx, dword ptr [esp + 070h]
push ebp
push esi
push edi
mov eax, dword ptr [eax + ebx*1]
test eax, eax
mov dword ptr [esp + 01Ch], eax
jne short loc_811467
mov ecx, dword ptr ds:[unk_c9ab80]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030120h
push ecx
call dword ptr [edx + 0144h]
mov edx, eax
add esp, 8
xor eax, eax
mov dword ptr [esp + 01Ch], edx
test edx, edx
je near ptr loc_811959
mov ecx, 0Dh
mov edi, edx
rep stosd
mov eax, dword ptr ds:[unk_c9ab74]
mov dword ptr [eax + ebx*1], edx
loc_811467:
mov ebp, dword ptr [esp + 074h]
lea ecx, [esp + 024h]
push 4
push ecx
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
jne short loc_811487
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
loc_811487:
mov edx, dword ptr [esp + 024h]
push edx
push ebx
call near ptr _Z25RpMatFXMaterialSetEffectsP10RpMaterial20RpMatFXMaterialFlags
add esp, 8
mov byte ptr [esp + 010h], 0
loc_81149a:
lea eax, [esp + 028h]
push 4
push eax
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
mov eax, dword ptr [esp + 028h]
dec eax
je near ptr loc_81176b
dec eax
je near ptr loc_8115d3
sub eax, 2
jne near ptr loc_81192f
lea ecx, [esp + 068h]
push 8
push ecx
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
lea edx, [esp + 02Ch]
push 4
push edx
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_811569
push 0
push 0
push 6
push ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_81189f
lea eax, [esp + 048h]
push eax
call near ptr _RwErrorGet
push ebp
call near ptr _Z19RwTextureStreamReadP8RwStream
mov edi, eax
add esp, 8
test edi, edi
jne short loc_81156b
lea ecx, [esp + 048h]
push ecx
call near ptr _RwErrorGet
mov eax, dword ptr [esp + 050h]
add esp, 4
cmp eax, 080000000h
je short loc_81156b
cmp eax, 016h
je short loc_81156b
lea edx, [esp + 048h]
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
loc_811569:
xor edi, edi
loc_81156b:
test ebp, ebp
je near ptr loc_81189f
test edi, edi
je short loc_8115bb
push 4
push ebx
call near ptr _MatFXGetData
mov edx, dword ptr [edi + 054h]
add esp, 8
mov esi, eax
inc edx
mov dword ptr [edi + 054h], edx
mov eax, dword ptr [esi]
test eax, eax
je short loc_8115a0
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_8115a0:
push 2
push esi
mov dword ptr [esi], edi
call near ptr __rpMatFXSetupDualRenderState
push 1
push esi
call near ptr __rpMatFXSetupDualRenderState
push edi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 014h
loc_8115bb:
mov edx, dword ptr [esp + 06Ch]
mov eax, dword ptr [esp + 068h]
push edx
push eax
push ebx
call near ptr _RpMatFXMaterialSetDualBlendModes
add esp, 0Ch
jmp near ptr loc_81192f
loc_8115d3:
lea ecx, [esp + 034h]
push 4
push ecx
push ebp
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
lea edx, [esp + 038h]
push 4
push edx
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
lea eax, [esp + 030h]
push 4
push eax
push ebp
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_811687
push 0
push 0
push 6
push ebp
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_81189f
lea ecx, [esp + 050h]
push ecx
call near ptr _RwErrorGet
push ebp
call near ptr _Z19RwTextureStreamReadP8RwStream
mov esi, eax
add esp, 8
test esi, esi
jne short loc_811689
lea edx, [esp + 050h]
push edx
call near ptr _RwErrorGet
mov eax, dword ptr [esp + 058h]
add esp, 4
cmp eax, 080000000h
je short loc_811689
cmp eax, 016h
je short loc_811689
lea eax, [esp + 050h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
loc_811687:
xor esi, esi
loc_811689:
test ebp, ebp
je near ptr loc_81189f
test esi, esi
mov ebp, 2
je short loc_8116d0
push ebp
push ebx
call near ptr _MatFXGetData
mov edx, dword ptr [esi + 054h]
add esp, 8
mov edi, eax
inc edx
mov dword ptr [esi + 054h], edx
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_8116c4
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [edi + 4], 0
loc_8116c4:
push esi
mov dword ptr [edi + 4], esi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_8116d0:
mov eax, dword ptr ds:[unk_c9ab74]
mov esi, dword ptr [esp + 07Ch]
xor bl, bl
mov edx, dword ptr [eax + esi*1]
mov byte ptr [esp + 014h], bl
loc_8116e2:
mov ecx, dword ptr [esp + 014h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_811745
inc bl
cmp bl, 2
mov byte ptr [esp + 014h], bl
jb short loc_8116e2
xor eax, eax
loc_811703:
mov edx, dword ptr [esp + 034h]
xor bl, bl
mov dword ptr [eax + 8], edx
mov eax, dword ptr ds:[unk_c9ab74]
mov byte ptr [esp + 018h], bl
mov edx, dword ptr [eax + esi*1]
loc_811718:
mov ecx, dword ptr [esp + 018h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], ebp
je short loc_811753
inc bl
cmp bl, 2
mov byte ptr [esp + 018h], bl
jb short loc_811718
mov edx, dword ptr [esp + 038h]
xor eax, eax
mov dword ptr [eax + 0Ch], edx
jmp near ptr loc_811927
loc_811745:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_811703
loc_811753:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
mov edx, dword ptr [esp + 038h]
mov dword ptr [eax + 0Ch], edx
jmp near ptr loc_811927
loc_81176b:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 074h]
and eax, 0FFh
lea edx, [esp + 044h]
push 4
lea eax, [eax + eax*2]
push edx
push esi
lea ebx, [ecx + eax*8]
call near ptr _RwStreamReadReal
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
lea eax, [esp + 03Ch]
push 4
push eax
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je near ptr loc_81189f
mov eax, dword ptr [esp + 03Ch]
xor ebp, ebp
cmp eax, ebp
je short loc_81181e
push ebp
push ebp
push 6
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je near ptr loc_81189f
lea ecx, [esp + 058h]
push ecx
call near ptr _RwErrorGet
push esi
call near ptr _Z19RwTextureStreamReadP8RwStream
mov edi, eax
add esp, 8
cmp edi, ebp
jne short loc_811820
lea edx, [esp + 058h]
push edx
call near ptr _RwErrorGet
mov eax, dword ptr [esp + 060h]
add esp, 4
cmp eax, 080000000h
je short loc_811820
cmp eax, 016h
je short loc_811820
lea ecx, [esp + 058h]
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 4
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
loc_81181e:
xor edi, edi
loc_811820:
cmp esi, ebp
je short loc_81189f
lea eax, [esp + 040h]
push 4
push eax
push esi
call near ptr _RwStreamReadInt32
add esp, 0Ch
test eax, eax
je short loc_811892
cmp dword ptr [esp + 040h], ebp
je short loc_8118a9
push ebp
push ebp
push 6
push esi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_811892
lea ecx, [esp + 060h]
push ecx
call near ptr _RwErrorGet
push esi
call near ptr _Z19RwTextureStreamReadP8RwStream
mov esi, eax
add esp, 8
cmp esi, ebp
jne short loc_8118ab
lea edx, [esp + 060h]
push edx
call near ptr _RwErrorGet
mov eax, dword ptr [esp + 068h]
add esp, 4
cmp eax, 080000000h
je short loc_8118ab
cmp eax, 016h
je short loc_8118ab
lea edx, [esp + 060h]
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 4
loc_811892:
cmp edi, ebp
je short loc_81189f
push edi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_81189f:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 060h
ret
loc_8118a9:
xor esi, esi
loc_8118ab:
cmp edi, ebp
je short loc_8118c5
mov dword ptr [ebx + 4], edi
mov dword ptr [ebx + 8], esi
mov eax, dword ptr [edi]
fild dword ptr [eax + 0Ch]
fdivr dword ptr ds:[fOne]
fstp dword ptr [ebx + 010h]
jmp short loc_8118e5
loc_8118c5:
cmp esi, ebp
je short loc_8118df
mov ecx, dword ptr [esp + 07Ch]
push esi
push ecx
call near ptr _RpMatFXMaterialSetBumpMapTexture
push esi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 0Ch
jmp short loc_8118e5
loc_8118df:
mov dword ptr [ebx + 4], ebp
mov dword ptr [ebx + 8], ebp
loc_8118e5:
mov edx, dword ptr ds:[unk_c9ab74]
mov eax, dword ptr [esp + 07Ch]
xor bl, bl
mov esi, 1
mov edx, dword ptr [edx + eax*1]
mov byte ptr [esp + 020h], bl
loc_8118fd:
mov ecx, dword ptr [esp + 020h]
mov eax, ecx
and eax, 0FFh
lea eax, [eax + eax*2]
cmp dword ptr [edx + eax*8 + 014h], esi
je short loc_81194b
inc bl
cmp bl, 2
mov byte ptr [esp + 020h], bl
jb short loc_8118fd
xor eax, eax
loc_81191e:
fld dword ptr [esp + 044h]
fchs
fstp dword ptr [eax + 0Ch]
loc_811927:
mov ebx, dword ptr [esp + 07Ch]
mov ebp, dword ptr [esp + 074h]
loc_81192f:
mov al, byte ptr [esp + 010h]
inc al
cmp al, 2
mov byte ptr [esp + 010h], al
jb near ptr loc_81149a
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
add esp, 060h
ret
loc_81194b:
and ecx, 0FFh
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*8]
jmp short loc_81191e
loc_811959:
pop edi
pop esi
pop ebp
pop ebx
add esp, 060h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
