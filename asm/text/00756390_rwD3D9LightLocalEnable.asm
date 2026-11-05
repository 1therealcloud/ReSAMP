.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _RpLightGetConeAngle:near
extern _RwD3D9SetLight:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern fZero:byte
extern unk_858cdc:byte
extern unk_c925e0:byte
extern unk_c925e4:byte
extern unk_c925e8:byte
extern unk_c925ec:byte
extern unk_c92614:byte
extern unk_c92618:byte
extern unk_c9261c:byte
extern unk_c92620:byte
extern unk_c92624:byte
extern unk_c92628:byte
extern unk_c9262c:byte
extern unk_c92634:byte
extern unk_c92638:byte
extern unk_c9263c:byte
extern unk_c92640:byte
extern unk_c92644:byte
extern unk_c926b0:byte
extern unk_c926b8:byte
extern unk_c926c0:byte
extern unk_c926c4:byte
extern unk_c926c8:byte
extern unk_c926cc:byte
extern unk_c926d0:byte
public __rwD3D9LightLocalEnable
public loc_7563c1
public loc_7563d3
public loc_75649e
public loc_7564e9
public loc_7564f9
public loc_75653d
public loc_756543
public loc_756592
public loc_7565a9
public loc_7565b7
public loc_7565cf
public loc_7565f0
public loc_7565f2
.text segment byte public use32 'CODE'
__rwD3D9LightLocalEnable:
mov eax, dword ptr ds:[unk_c926b0]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
lea esi, [eax + edi*1]
mov eax, dword ptr [eax + edi*1]
test eax, eax
jge short loc_7563d3
mov eax, dword ptr ds:[unk_c926b8]
test eax, eax
je short loc_7563c1
mov ecx, dword ptr ds:[unk_c926c4]
dec eax
mov dword ptr ds:[unk_c926b8], eax
mov edx, dword ptr [ecx + eax*4]
mov dword ptr [esi], edx
jmp short loc_7563d3
loc_7563c1:
mov eax, dword ptr ds:[unk_c926c0]
mov dword ptr [esi], eax
mov eax, dword ptr ds:[unk_c926c0]
inc eax
mov dword ptr ds:[unk_c926c0], eax
loc_7563d3:
mov ecx, dword ptr [edi + 018h]
mov dword ptr ds:[unk_c925e4], ecx
mov edx, dword ptr [edi + 01Ch]
mov dword ptr ds:[unk_c925e8], edx
mov eax, dword ptr [edi + 020h]
mov dword ptr ds:[unk_c925ec], eax
mov ecx, dword ptr [edi + 4]
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, eax
add esp, 4
mov edx, dword ptr [ecx + 030h]
mov dword ptr ds:[unk_c92614], edx
mov eax, dword ptr [ecx + 034h]
mov dword ptr ds:[unk_c92618], eax
mov edx, dword ptr [ecx + 038h]
mov dword ptr ds:[unk_c9261c], edx
fld dword ptr [edi + 014h]
fcom dword ptr ds:[fZero]
fst dword ptr ds:[unk_c9262c]
fnstsw ax
test ah, 044h
jnp near ptr loc_7565f0
mov eax, dword ptr [esi + 4]
mov dword ptr ds:[unk_c92634], eax
xor eax, eax
fld dword ptr [esi + 8]
fdiv st(0), st(1)
fstp dword ptr ds:[unk_c92638]
fld st(0)
fmul st(0), st(1)
fdivr dword ptr [esi + 0Ch]
fstp dword ptr ds:[unk_c9263c]
mov al, byte ptr [edi + 1]
cmp eax, 080h
fstp st(0)
jne short loc_75649e
mov dword ptr ds:[unk_c925e0], 1
mov dword ptr ds:[unk_c92620], 0
mov dword ptr ds:[unk_c92624], 0
mov dword ptr ds:[unk_c92628], 0
mov dword ptr ds:[unk_c92640], 0
mov dword ptr ds:[unk_c92644], 0
jmp near ptr loc_756543
loc_75649e:
cmp eax, 081h
jne short loc_7564f9
mov dword ptr ds:[unk_c925e0], 2
mov edx, dword ptr [ecx + 020h]
mov dword ptr ds:[unk_c92620], edx
mov eax, dword ptr [ecx + 024h]
mov dword ptr ds:[unk_c92624], eax
mov ecx, dword ptr [ecx + 028h]
push edi
mov dword ptr ds:[unk_c92628], ecx
call near ptr _RpLightGetConeAngle
db 0DCh,0C0h ; fadd st(0), st(0)
add esp, 4
fcom dword ptr ds:[_Pi]
fnstsw ax
test ah, 5
jp short loc_7564e9
fst dword ptr ds:[unk_c92640]
jmp short loc_75653d
loc_7564e9:
fld dword ptr ds:[unk_858cdc]
fsubr st(0), st(1)
fstp dword ptr ds:[unk_c92640]
jmp short loc_75653d
loc_7564f9:
cmp eax, 082h
jne near ptr loc_7565f2
mov dword ptr ds:[unk_c925e0], 2
mov edx, dword ptr [ecx + 020h]
mov dword ptr ds:[unk_c92620], edx
mov eax, dword ptr [ecx + 024h]
mov dword ptr ds:[unk_c92624], eax
mov ecx, dword ptr [ecx + 028h]
push edi
mov dword ptr ds:[unk_c92628], ecx
mov dword ptr ds:[unk_c92640], 0
call near ptr _RpLightGetConeAngle
add esp, 4
db 0DCh,0C0h ; fadd st(0), st(0)
loc_75653d:
fstp dword ptr ds:[unk_c92644]
loc_756543:
mov edx, dword ptr [esi]
push offset unk_c925e0
push edx
call near ptr _RwD3D9SetLight
mov eax, dword ptr ds:[unk_c926d0]
mov ecx, dword ptr ds:[unk_c926cc]
mov esi, dword ptr [esi]
add esp, 8
cmp ecx, eax
jb short loc_7565cf
mov ecx, dword ptr ds:[unk_c926c8]
mov edi, eax
add eax, 8
push 0103050Dh
test ecx, ecx
mov dword ptr ds:[unk_c926d0], eax
jne short loc_756592
mov ecx, dword ptr ds:[_RwEngineInstance]
shl eax, 2
push eax
call dword ptr [ecx + 0134h]
add esp, 8
jmp short loc_7565a9
loc_756592:
lea edx, [eax*4]
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
push ecx
call dword ptr [eax + 013Ch]
add esp, 0Ch
loc_7565a9:
mov dword ptr ds:[unk_c926c8], eax
mov eax, dword ptr ds:[unk_c926d0]
cmp edi, eax
jae short loc_7565cf
loc_7565b7:
mov ecx, dword ptr ds:[unk_c926c8]
inc edi
mov dword ptr [ecx + edi*4 - 4], 0
mov eax, dword ptr ds:[unk_c926d0]
cmp edi, eax
jb short loc_7565b7
loc_7565cf:
mov edx, dword ptr ds:[unk_c926c8]
mov eax, dword ptr ds:[unk_c926cc]
pop edi
mov dword ptr [edx + eax*4], esi
mov eax, dword ptr ds:[unk_c926cc]
inc eax
pop esi
mov dword ptr ds:[unk_c926cc], eax
mov eax, 1
ret
loc_7565f0:
fstp st(0)
loc_7565f2:
pop edi
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
