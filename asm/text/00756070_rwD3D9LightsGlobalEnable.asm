.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AmbientSaturated:byte
extern _RwD3D9SetLight:near
extern _RwD3D9SetRenderState:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern unk_8e241c:byte
extern unk_8e2420:byte
extern unk_8e2424:byte
extern unk_c92648:byte
extern unk_c9264c:byte
extern unk_c92650:byte
extern unk_c92654:byte
extern unk_c92688:byte
extern unk_c9268c:byte
extern unk_c92690:byte
extern unk_c926b0:byte
extern unk_c926b8:byte
extern unk_c926c0:byte
extern unk_c926c4:byte
extern unk_c926c8:byte
extern unk_c926cc:byte
extern unk_c926d0:byte
public __rwD3D9LightsGlobalEnable
public loc_7560a8
public loc_7560fa
public loc_75610f
public loc_7561a2
public loc_7561ac
public loc_7561ba
public loc_7561d2
public loc_7561ed
public loc_75621a
public loc_75621f
public loc_756244
.text segment byte public use32 'CODE'
__rwD3D9LightsGlobalEnable:
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
xor esi, esi
mov dword ptr ds:[unk_8e2424], 03F800000h
mov dword ptr ds:[_AmbientSaturated], esi
mov dword ptr ds:[unk_8e241c], esi
mov dword ptr ds:[unk_8e2420], esi
mov eax, dword ptr [eax + 4]
mov ebp, dword ptr [eax + 03Ch]
lea ebx, [eax + 03Ch]
cmp ebp, ebx
je near ptr loc_756244
push edi
loc_7560a8:
lea eax, [ebp - 034h]
test eax, eax
je near ptr loc_75621f
mov cl, byte ptr [esp + 014h]
mov dl, byte ptr [eax + 2]
db 084h,0D1h ; test cl, dl
je near ptr loc_75621f
cmp byte ptr [eax + 1], 1
jne near ptr loc_7561ed
mov edx, dword ptr ds:[unk_c926b0]
mov ecx, dword ptr [edx + eax*1]
lea esi, [edx + eax*1]
test ecx, ecx
jge short loc_75610f
mov ecx, dword ptr ds:[unk_c926b8]
test ecx, ecx
je short loc_7560fa
mov edx, dword ptr ds:[unk_c926c4]
dec ecx
mov dword ptr ds:[unk_c926b8], ecx
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [esi], ecx
jmp short loc_75610f
loc_7560fa:
mov edx, dword ptr ds:[unk_c926c0]
mov dword ptr [esi], edx
mov ecx, dword ptr ds:[unk_c926c0]
inc ecx
mov dword ptr ds:[unk_c926c0], ecx
loc_75610f:
mov ecx, dword ptr [eax + 018h]
mov dword ptr ds:[unk_c9264c], ecx
mov edx, dword ptr [eax + 01Ch]
mov dword ptr ds:[unk_c92650], edx
mov ecx, dword ptr [eax + 020h]
mov dword ptr ds:[unk_c92654], ecx
mov edx, dword ptr [eax + 4]
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [eax + 020h]
add eax, 020h
mov dword ptr ds:[unk_c92688], ecx
push offset unk_c92648
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_c9268c], edx
mov eax, dword ptr [eax + 8]
mov dword ptr ds:[unk_c92690], eax
mov ecx, dword ptr [esi]
push ecx
call near ptr _RwD3D9SetLight
mov eax, dword ptr ds:[unk_c926d0]
mov ecx, dword ptr ds:[unk_c926cc]
mov esi, dword ptr [esi]
add esp, 0Ch
cmp ecx, eax
jb short loc_7561d2
mov ecx, dword ptr ds:[unk_c926c8]
mov edi, eax
add eax, 8
push 0103050Dh
mov dword ptr ds:[unk_c926d0], eax
lea edx, [eax*4]
mov eax, dword ptr ds:[_RwEngineInstance]
test ecx, ecx
push edx
jne short loc_7561a2
call dword ptr [eax + 0134h]
add esp, 8
jmp short loc_7561ac
loc_7561a2:
push ecx
call dword ptr [eax + 013Ch]
add esp, 0Ch
loc_7561ac:
mov dword ptr ds:[unk_c926c8], eax
mov eax, dword ptr ds:[unk_c926d0]
cmp edi, eax
jae short loc_7561d2
loc_7561ba:
mov ecx, dword ptr ds:[unk_c926c8]
inc edi
mov dword ptr [ecx + edi*4 - 4], 0
mov eax, dword ptr ds:[unk_c926d0]
cmp edi, eax
jb short loc_7561ba
loc_7561d2:
mov edx, dword ptr ds:[unk_c926c8]
mov eax, dword ptr ds:[unk_c926cc]
mov dword ptr [edx + eax*4], esi
mov eax, dword ptr ds:[unk_c926cc]
inc eax
mov dword ptr ds:[unk_c926cc], eax
jmp short loc_75621a
loc_7561ed:
fld dword ptr ds:[_AmbientSaturated]
fadd dword ptr [eax + 018h]
fstp dword ptr ds:[_AmbientSaturated]
fld dword ptr ds:[unk_8e241c]
fadd dword ptr [eax + 01Ch]
fstp dword ptr ds:[unk_8e241c]
fld dword ptr ds:[unk_8e2420]
fadd dword ptr [eax + 020h]
fstp dword ptr ds:[unk_8e2420]
loc_75621a:
mov esi, 1
loc_75621f:
mov ebp, dword ptr [ebp]
cmp ebp, ebx
jne near ptr loc_7560a8
test esi, esi
pop edi
je short loc_756244
push -1
push 08Bh
call near ptr _RwD3D9SetRenderState
add esp, 8
mov eax, esi
pop esi
pop ebp
pop ebx
ret
loc_756244:
push 0
push 08Bh
call near ptr _RwD3D9SetRenderState
add esp, 8
mov eax, esi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
