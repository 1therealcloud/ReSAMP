.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _isalpha:near
extern _isdigit:near
extern a2d:byte
extern aBinormal_0:byte
extern aBlendindices_0:byte
extern aBlendweight_0:byte
extern aCentroid:byte
extern aColor_0:byte
extern aCube:byte
extern aD2:byte
extern aD4:byte
extern aD8:byte
extern aDepth_0:byte
extern aEq:byte
extern aFog_0:byte
extern aGe:byte
extern aGt:byte
extern aLe:byte
extern aLt:byte
extern aNe:byte
extern aNormal_0:byte
extern aPosition_0:byte
extern aPositiont_0:byte
extern aPp:byte
extern aPsize_0:byte
extern aSample_0:byte
extern aSat_0:byte
extern aTangent_0:byte
extern aTessfactor_0:byte
extern aTexcoord_0:byte
extern aVolume:byte
extern aX2:byte
extern aX4:byte
extern aX8:byte
extern atoi:near
extern unk_877d70:byte
extern unk_877d74:byte
extern unk_877d78:byte
extern unk_8793c8:byte
extern unk_879410:byte
public ?DecodeOpcode@CAssembler@D3DXShader@@IAEHPAUD3DXTOKEN@2@@Z
public loc_76fccb
public loc_76fcd1
public loc_76fcda
public loc_76fce0
public loc_76fd16
public loc_76fd2a
public loc_76fd34
public loc_76fd52
public loc_76fd56
public loc_76fd5b
public loc_76fd6b
public loc_76fdb1
public loc_76fdbb
public loc_76fdc5
public loc_76fdcf
public loc_76fdd9
public loc_76fde3
public loc_76fded
public loc_76fe12
public loc_76fe1c
public loc_76fe26
public loc_76fe30
public loc_76fe38
public loc_76fe73
public loc_76fe7c
public loc_76fe84
public loc_76fe8e
public loc_76fe98
public loc_76fea4
public loc_76fec2
public loc_76fec6
public loc_76fedc
public loc_76fee6
public loc_76fef0
public loc_76fef9
public loc_76ff0c
public loc_76ff1e
public loc_76ff2d
public loc_76ff31
public loc_76ff3d
public loc_76ff67
public loc_76ff8d
public loc_76ffb5
public loc_76ffd0
public loc_76ffeb
public loc_770006
public loc_770021
public loc_77003e
public loc_770047
public loc_770067
public loc_770080
public loc_770097
public loc_7700b2
public loc_7700d7
public loc_7700ec
public loc_770100
public loc_770110
public loc_770112
public loc_770129
public loc_77012f
public loc_770144
public loc_77014d
public loc_770167
public loc_770189
public loc_77019e
public loc_7701b7
public loc_7701d0
public loc_7701eb
public loc_770204
public loc_770233
public loc_770249
public loc_770261
public loc_77028d
public loc_7702a3
public loc_7702b7
public loc_7702bd
public loc_7702c7
public loc_7702cc
public loc_7702e1
public loc_7702f5
public loc_770305
public loc_770307
public loc_770319
public loc_77031f
public loc_770334
public loc_77033d
public loc_77036b
public loc_770384
public loc_77039d
public loc_7703b8
public loc_7703d1
public loc_770400
public loc_770416
public loc_77042e
public loc_770456
public loc_77046c
public loc_770484
public loc_770485
public loc_7704a3
public loc_7704cb
public loc_7704e6
public loc_7704fd
public loc_770518
public loc_770533
public loc_770550
public loc_770554
public loc_77058c
public loc_7705b7
public loc_7705c5
public loc_7705cc
public loc_7705d3
public loc_7705f0
.text segment byte public use32 'CODE'
?DecodeOpcode@CAssembler@D3DXShader@@IAEHPAUD3DXTOKEN@2@@Z:
sub esp, 050h
mov eax, dword ptr [esp + 054h]
mov eax, dword ptr [eax + 8]
push ebx
mov ebx, ecx
xor ecx, ecx
push ebp
push esi
mov dword ptr [ebx + 054h], ecx
cmp byte ptr [eax], cl
push edi
mov dword ptr [esp + 048h], ebx
mov dword ptr [esp + 010h], 010Dh
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 044h], 1
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 034h], ecx
mov dword ptr [esp + 038h], ecx
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 028h], ecx
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 064h], eax
je near ptr loc_7705d3
loc_76fccb:
mov edx, dword ptr [esp + 064h]
jmp short loc_76fcda
loc_76fcd1:
cmp al, 05Fh
je short loc_76fce0
inc edx
mov dword ptr [esp + 064h], edx
loc_76fcda:
mov al, byte ptr [edx]
test al, al
jne short loc_76fcd1
loc_76fce0:
mov esi, dword ptr [esp + 040h]
mov eax, edx
sub eax, esi
cmp eax, 0Fh
ja near ptr loc_7705cc
mov ecx, eax
mov ebp, ecx
shr ecx, 2
lea edi, [esp + 050h]
rep movsd
mov ecx, ebp
push 3
pop ebp
and ecx, ebp
rep movsb
and byte ptr [esp + eax*1 + 050h], 0
cmp byte ptr [edx], 0
je short loc_76fd16
inc edx
mov dword ptr [esp + 064h], edx
loc_76fd16:
mov dword ptr [esp + 040h], edx
xor edx, edx
cmp dword ptr [esp + 044h], edx
je near ptr loc_76ff3d
xor edi, edi
xor ebp, ebp
loc_76fd2a:
mov esi, dword ptr [ebp + unk_877d70]
lea eax, [esp + 050h]
loc_76fd34:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_76fd56
test cl, cl
je short loc_76fd52
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_76fd56
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_76fd34
loc_76fd52:
xor eax, eax
jmp short loc_76fd5b
loc_76fd56:
sbb eax, eax
sbb eax, -1
loc_76fd5b:
test eax, eax
je short loc_76fd6b
add ebp, 044h
inc edi
cmp ebp, 01650h
jb short loc_76fd2a
loc_76fd6b:
cmp edi, 054h
je near ptr loc_7705cc
mov ecx, dword ptr [ebx + 038h]
mov eax, edi
imul eax, eax, 011h
add eax, ecx
mov eax, dword ptr [eax*4 + unk_877d78]
cmp eax, -6
ja short loc_76fded
je short loc_76fde3
sub eax, 0
je short loc_76fdd9
dec eax
je short loc_76fdcf
dec eax
je short loc_76fdc5
dec eax
je short loc_76fdbb
dec eax
je short loc_76fdb1
dec eax
jne near ptr loc_76fe38
mov dword ptr [esp + 010h], 0107h
jmp near ptr loc_76fe38
loc_76fdb1:
mov dword ptr [esp + 010h], 0106h
jmp short loc_76fe38
loc_76fdbb:
mov dword ptr [esp + 010h], 0105h
jmp short loc_76fe38
loc_76fdc5:
mov dword ptr [esp + 010h], 0104h
jmp short loc_76fe38
loc_76fdcf:
mov dword ptr [esp + 010h], 0103h
jmp short loc_76fe38
loc_76fdd9:
mov dword ptr [esp + 010h], 0102h
jmp short loc_76fe38
loc_76fde3:
mov dword ptr [esp + 010h], 010Ch
jmp short loc_76fe38
loc_76fded:
cmp eax, -5
je short loc_76fe30
cmp eax, -4
je short loc_76fe26
cmp eax, -3
je short loc_76fe1c
cmp eax, -2
je short loc_76fe12
cmp eax, -1
jne short loc_76fe38
mov dword ptr [ebx + 054h], 07E7h
jmp near ptr loc_7705cc
loc_76fe12:
mov dword ptr [esp + 010h], 0109h
jmp short loc_76fe38
loc_76fe1c:
mov dword ptr [esp + 010h], 0108h
jmp short loc_76fe38
loc_76fe26:
mov dword ptr [esp + 010h], 010Ah
jmp short loc_76fe38
loc_76fe30:
mov dword ptr [esp + 010h], 010Bh
loc_76fe38:
and dword ptr [esp + 044h], 0
imul edi, edi, 044h
cmp ecx, 6
mov edi, dword ptr [edi + unk_877d74]
mov dword ptr [esp + 01Ch], edi
jl short loc_76fe73
cmp ecx, 9
jg short loc_76fe73
mov edx, dword ptr [esp + 010h]
mov esi, 0103h
cmp edx, esi
jl short loc_76fe7c
mov ebp, 0107h
cmp edx, ebp
jg short loc_76fe7c
xor eax, eax
inc eax
mov dword ptr [esp + 02Ch], eax
jmp short loc_76fe84
loc_76fe73:
mov edx, dword ptr [esp + 010h]
mov esi, 0103h
loc_76fe7c:
xor eax, eax
inc eax
mov ebp, 0107h
loc_76fe84:
cmp ecx, 4
jl short loc_76fe8e
cmp ecx, 5
jle short loc_76fe98
loc_76fe8e:
cmp ecx, 6
jl short loc_76fea4
cmp ecx, 0Eh
jg short loc_76fea4
loc_76fe98:
cmp edx, esi
jl short loc_76fea4
cmp edx, ebp
jg short loc_76fea4
mov dword ptr [esp + 034h], eax
loc_76fea4:
cmp ecx, 0Dh
jl short loc_76fec6
cmp ecx, 0Eh
jg short loc_76fec6
cmp edi, 05Bh
je short loc_76fec2
cmp edi, 05Ch
je short loc_76fec2
cmp edi, 01Fh
je short loc_76fec2
cmp edi, 042h
jne short loc_76fec6
loc_76fec2:
mov dword ptr [esp + 038h], eax
loc_76fec6:
cmp ecx, 0Ah
jl short loc_76fedc
cmp ecx, 0Eh
jg short loc_76fedc
cmp edx, esi
jl short loc_76fedc
cmp edx, ebp
jg short loc_76fedc
mov dword ptr [esp + 03Ch], eax
loc_76fedc:
cmp ecx, 4
jl short loc_76fee6
cmp ecx, 5
jle short loc_76fef0
loc_76fee6:
cmp ecx, 0Ah
jl short loc_76fef9
cmp ecx, 0Eh
jg short loc_76fef9
loc_76fef0:
cmp edi, 01Fh
jne short loc_76fef9
mov dword ptr [esp + 024h], eax
loc_76fef9:
cmp ecx, 0Dh
jl short loc_76ff0c
cmp ecx, 0Eh
jg short loc_76ff0c
cmp edi, 01Fh
jne short loc_76ff0c
mov dword ptr [esp + 030h], eax
loc_76ff0c:
test ecx, ecx
jl short loc_76ff1e
cmp ecx, 5
jg short loc_76ff1e
cmp edi, 01Fh
jne short loc_76ff1e
mov dword ptr [esp + 028h], eax
loc_76ff1e:
cmp edi, 028h
je short loc_76ff2d
cmp edi, 02Ch
je short loc_76ff2d
cmp edi, 05Eh
jne short loc_76ff31
loc_76ff2d:
mov dword ptr [esp + 020h], eax
loc_76ff31:
mov dword ptr [ebx + 054h], 07E8h
jmp near ptr loc_770554
loc_76ff3d:
cmp dword ptr [esp + 034h], edx
je short loc_76ff67
push 4
mov edi, offset aSat_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_76ff67
or byte ptr [esp + 016h], 010h
mov dword ptr [esp + 02Ch], edx
mov dword ptr [esp + 034h], edx
jmp near ptr loc_770554
loc_76ff67:
cmp dword ptr [esp + 038h], edx
je short loc_76ff8d
push 9
mov edi, offset aCentroid
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_76ff8d
or byte ptr [esp + 016h], 040h
mov dword ptr [esp + 038h], edx
jmp near ptr loc_770554
loc_76ff8d:
cmp dword ptr [esp + 02Ch], edx
je near ptr loc_770047
mov edi, offset aX8
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_76ffb5
mov dword ptr [esp + 014h], 03000000h
jmp near ptr loc_77003e
loc_76ffb5:
mov edi, offset aX4
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_76ffd0
mov dword ptr [esp + 014h], 02000000h
jmp short loc_77003e
loc_76ffd0:
mov edi, offset aX2
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_76ffeb
mov dword ptr [esp + 014h], 01000000h
jmp short loc_77003e
loc_76ffeb:
mov edi, offset aD2
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_770006
mov dword ptr [esp + 014h], 0F000000h
jmp short loc_77003e
loc_770006:
mov edi, offset aD4
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_770021
mov dword ptr [esp + 014h], 0E000000h
jmp short loc_77003e
loc_770021:
mov edi, offset aD8
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne near ptr loc_7705cc
mov dword ptr [esp + 014h], 0D000000h
loc_77003e:
mov dword ptr [esp + 02Ch], edx
jmp near ptr loc_770554
loc_770047:
cmp dword ptr [esp + 024h], edx
je short loc_7700b2
xor eax, eax
mov edi, offset a2d
lea esi, [esp + 050h]
mov ecx, ebp
xor edx, edx
repe cmpsb
jne short loc_770067
mov eax, 010000000h
jmp short loc_770097
loc_770067:
push 5
mov edi, offset aCube
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_770080
mov eax, 018000000h
jmp short loc_770097
loc_770080:
push 7
mov edi, offset aVolume
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_770097
mov eax, 020000000h
loc_770097:
or dword ptr [esp + 018h], eax
xor edx, edx
cmp eax, edx
mov dword ptr [esp + 024h], edx
je short loc_7700b2
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 028h], edx
jmp near ptr loc_770554
loc_7700b2:
cmp dword ptr [esp + 03Ch], edx
je short loc_7700d7
mov edi, offset aPp
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_7700d7
or byte ptr [esp + 016h], 020h
mov dword ptr [esp + 03Ch], edx
jmp near ptr loc_770554
loc_7700d7:
cmp dword ptr [esp + 030h], edx
je near ptr loc_7702cc
cmp byte ptr [esp + 050h], 0
lea esi, [esp + 050h]
je short loc_770110
loc_7700ec:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_770100
inc esi
cmp byte ptr [esi], 0
jne short loc_7700ec
loc_770100:
cmp byte ptr [esi], 0
je short loc_770110
push esi
call near ptr atoi
pop ecx
mov ebp, eax
jmp short loc_770112
loc_770110:
xor ebp, ebp
loc_770112:
cmp ebp, 0Fh
ja near ptr loc_7702c7
mov bl, byte ptr [esi]
test bl, bl
mov dword ptr [esp + 04Ch], esi
je short loc_770129
and byte ptr [esi], 0
inc esi
loc_770129:
mov al, byte ptr [esi]
test al, al
je short loc_77014d
loc_77012f:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_770144
inc esi
mov al, byte ptr [esi]
test al, al
jne short loc_77012f
loc_770144:
cmp byte ptr [esi], 0
jne near ptr loc_7702bd
loc_77014d:
push 9
mov edi, offset aPosition_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770189
test ebp, ebp
je near ptr loc_7702bd
loc_770167:
and dword ptr [esp + 030h], 0
mov ebx, dword ptr [esp + 048h]
and ebp, 0Fh
shl ebp, 010h
and eax, 0Fh
or ebp, eax
or dword ptr [esp + 018h], ebp
and dword ptr [esp + 024h], 0
jmp near ptr loc_770554
loc_770189:
push 0Ch
mov edi, offset aBlendweight_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_77019e
inc eax
jmp short loc_770167
loc_77019e:
push 0Dh
mov edi, offset aBlendindices_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_7701b7
push 2
jmp near ptr loc_7702b7
loc_7701b7:
push 7
mov edi, offset aNormal_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_7701d0
push 3
jmp near ptr loc_7702b7
loc_7701d0:
push 6
pop eax
mov edi, offset aPsize_0
lea esi, [esp + 050h]
mov ecx, eax
xor edx, edx
repe cmpsb
jne short loc_7701eb
push 4
jmp near ptr loc_7702b7
loc_7701eb:
push 9
mov edi, offset aTexcoord_0
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_770204
push 5
jmp near ptr loc_7702b7
loc_770204:
push 8
mov edi, offset aTangent_0
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_770167
push 9
mov edi, offset aBinormal_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770233
push 7
jmp near ptr loc_7702b7
loc_770233:
push 0Bh
mov edi, offset aTessfactor_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770249
push 8
jmp short loc_7702b7
loc_770249:
push 0Ah
pop eax
mov edi, offset aPositiont_0
lea esi, [esp + 050h]
mov ecx, eax
xor edx, edx
repe cmpsb
jne short loc_770261
push 9
jmp short loc_7702b7
loc_770261:
push 6
mov edi, offset aColor_0
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_770167
push 4
mov edi, offset aFog_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_77028d
push 0Bh
jmp short loc_7702b7
loc_77028d:
push 6
mov edi, offset aDepth_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_7702a3
push 0Ch
jmp short loc_7702b7
loc_7702a3:
push 7
mov edi, offset aSample_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_7702bd
push 0Dh
loc_7702b7:
pop eax
jmp near ptr loc_770167
loc_7702bd:
mov eax, dword ptr [esp + 04Ch]
mov byte ptr [eax], bl
mov ebx, dword ptr [esp + 048h]
loc_7702c7:
push 3
pop ebp
xor edx, edx
loc_7702cc:
cmp dword ptr [esp + 028h], edx
je near ptr loc_7704a3
cmp byte ptr [esp + 050h], 0
lea esi, [esp + 050h]
je short loc_770305
loc_7702e1:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_7702f5
inc esi
cmp byte ptr [esi], 0
jne short loc_7702e1
loc_7702f5:
cmp byte ptr [esi], 0
je short loc_770305
push esi
call near ptr atoi
pop ecx
mov ebp, eax
jmp short loc_770307
loc_770305:
xor ebp, ebp
loc_770307:
cmp ebp, 0Fh
ja near ptr loc_7705cc
cmp byte ptr [esi], 0
je short loc_770319
and byte ptr [esi], 0
inc esi
loc_770319:
mov al, byte ptr [esi]
test al, al
je short loc_77033d
loc_77031f:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_770334
inc esi
mov al, byte ptr [esi]
test al, al
jne short loc_77031f
loc_770334:
cmp byte ptr [esi], 0
jne near ptr loc_7705cc
loc_77033d:
push 9
mov edi, offset aPosition_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
je near ptr loc_770485
push 0Ch
mov edi, offset aBlendweight_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_77036b
inc eax
jmp near ptr loc_770485
loc_77036b:
push 0Dh
mov edi, offset aBlendindices_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770384
push 2
jmp near ptr loc_770484
loc_770384:
push 7
mov edi, offset aNormal_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_77039d
push 3
jmp near ptr loc_770484
loc_77039d:
push 6
pop eax
mov edi, offset aPsize_0
lea esi, [esp + 050h]
mov ecx, eax
xor edx, edx
repe cmpsb
jne short loc_7703b8
push 4
jmp near ptr loc_770484
loc_7703b8:
push 9
mov edi, offset aTexcoord_0
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7703d1
push 5
jmp near ptr loc_770484
loc_7703d1:
push 8
mov edi, offset aTangent_0
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_770485
push 9
mov edi, offset aBinormal_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770400
push 7
jmp near ptr loc_770484
loc_770400:
push 0Bh
mov edi, offset aTessfactor_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770416
push 8
jmp short loc_770484
loc_770416:
push 0Ah
pop eax
mov edi, offset aPositiont_0
lea esi, [esp + 050h]
mov ecx, eax
xor edx, edx
repe cmpsb
jne short loc_77042e
push 9
jmp short loc_770484
loc_77042e:
push 6
mov edi, offset aColor_0
lea esi, [esp + 054h]
pop ecx
xor edx, edx
repe cmpsb
je short loc_770485
push 4
mov edi, offset aFog_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_770456
push 0Bh
jmp short loc_770484
loc_770456:
push 6
mov edi, offset aDepth_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_77046c
push 0Ch
jmp short loc_770484
loc_77046c:
push 7
mov edi, offset aSample_0
lea esi, [esp + 054h]
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_7705cc
push 0Dh
loc_770484:
pop eax
loc_770485:
and dword ptr [esp + 028h], 0
and ebp, 0Fh
shl ebp, 010h
and eax, 0Fh
or ebp, eax
and dword ptr [esp + 024h], 0
mov dword ptr [esp + 018h], ebp
jmp near ptr loc_770554
loc_7704a3:
cmp dword ptr [esp + 020h], edx
je near ptr loc_7705cc
mov edi, offset aGt
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_7704cb
mov dword ptr [esp + 018h], 1
jmp near ptr loc_770550
loc_7704cb:
mov edi, offset aEq
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_7704e6
mov dword ptr [esp + 018h], 2
jmp short loc_770550
loc_7704e6:
mov edi, offset aGe
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_7704fd
mov dword ptr [esp + 018h], ebp
jmp short loc_770550
loc_7704fd:
mov edi, offset aLt
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_770518
mov dword ptr [esp + 018h], 4
jmp short loc_770550
loc_770518:
mov edi, offset aNe
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne short loc_770533
mov dword ptr [esp + 018h], 5
jmp short loc_770550
loc_770533:
mov edi, offset aLe
lea esi, [esp + 050h]
mov ecx, ebp
xor eax, eax
repe cmpsb
jne near ptr loc_7705cc
mov dword ptr [esp + 018h], 6
loc_770550:
mov dword ptr [esp + 020h], edx
loc_770554:
mov eax, dword ptr [esp + 064h]
cmp byte ptr [eax], 0
jne near ptr loc_76fccb
cmp dword ptr [esp + 01Ch], 028h
jne short loc_77058c
cmp dword ptr [esp + 020h], 0
jne short loc_7705c5
mov eax, dword ptr [ebx + 038h]
cmp dword ptr [eax*4 + unk_8793c8], -1
je short loc_7705cc
mov dword ptr [esp + 01Ch], 029h
mov dword ptr [esp + 010h], 010Ch
loc_77058c:
cmp dword ptr [esp + 01Ch], 02Ch
jne short loc_7705b7
cmp dword ptr [esp + 020h], 0
jne short loc_7705c5
mov eax, dword ptr [ebx + 038h]
cmp dword ptr [eax*4 + unk_879410], -1
je short loc_7705cc
mov dword ptr [esp + 01Ch], 02Dh
mov dword ptr [esp + 010h], 010Ch
loc_7705b7:
cmp dword ptr [esp + 01Ch], 05Eh
jne short loc_7705c5
cmp dword ptr [esp + 020h], 0
jne short loc_7705cc
loc_7705c5:
cmp dword ptr [esp + 028h], 0
je short loc_7705d3
loc_7705cc:
mov eax, 010Dh
jmp short loc_7705f0
loc_7705d3:
mov eax, dword ptr [esp + 01Ch]
and dword ptr [ebx + 054h], 0
mov dword ptr [ebx + 040h], eax
mov eax, dword ptr [esp + 014h]
mov dword ptr [ebx + 044h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebx + 048h], eax
mov eax, dword ptr [esp + 010h]
loc_7705f0:
pop edi
pop esi
pop ebp
pop ebx
add esp, 050h
ret 4
.text ends
end
