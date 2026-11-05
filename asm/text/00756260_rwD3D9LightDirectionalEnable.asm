.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9SetLight:near
extern _RwEngineInstance:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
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
public __rwD3D9LightDirectionalEnable
public loc_756294
public loc_7562a9
public loc_75633c
public loc_756346
public loc_756354
public loc_75636c
.text segment byte public use32 'CODE'
__rwD3D9LightDirectionalEnable:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c926b0]
push esi
push edi
lea esi, [ecx + eax*1]
mov ecx, dword ptr [ecx + eax*1]
test ecx, ecx
jge short loc_7562a9
mov ecx, dword ptr ds:[unk_c926b8]
test ecx, ecx
je short loc_756294
mov edx, dword ptr ds:[unk_c926c4]
dec ecx
mov dword ptr ds:[unk_c926b8], ecx
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [esi], ecx
jmp short loc_7562a9
loc_756294:
mov edx, dword ptr ds:[unk_c926c0]
mov dword ptr [esi], edx
mov ecx, dword ptr ds:[unk_c926c0]
inc ecx
mov dword ptr ds:[unk_c926c0], ecx
loc_7562a9:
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
jb short loc_75636c
mov ecx, dword ptr ds:[unk_c926c8]
mov edi, eax
add eax, 8
push 0103050Dh
mov dword ptr ds:[unk_c926d0], eax
lea edx, [eax*4]
mov eax, dword ptr ds:[_RwEngineInstance]
test ecx, ecx
push edx
jne short loc_75633c
call dword ptr [eax + 0134h]
add esp, 8
jmp short loc_756346
loc_75633c:
push ecx
call dword ptr [eax + 013Ch]
add esp, 0Ch
loc_756346:
mov dword ptr ds:[unk_c926c8], eax
mov eax, dword ptr ds:[unk_c926d0]
cmp edi, eax
jae short loc_75636c
loc_756354:
mov ecx, dword ptr ds:[unk_c926c8]
inc edi
mov dword ptr [ecx + edi*4 - 4], 0
mov eax, dword ptr ds:[unk_c926d0]
cmp edi, eax
jb short loc_756354
loc_75636c:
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
db 090h,090h,090h
.text ends
end
