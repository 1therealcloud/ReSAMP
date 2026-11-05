.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AmbientSaturated:byte
extern _RwD3D9GetCaps:near
extern _RwEngineInstance:byte
extern unk_8e241c:byte
extern unk_8e2420:byte
extern unk_8e2424:byte
extern unk_c925e4:byte
extern unk_c925e8:byte
extern unk_c925ec:byte
extern unk_c925f0:byte
extern unk_c925f4:byte
extern unk_c925f8:byte
extern unk_c925fc:byte
extern unk_c92600:byte
extern unk_c92604:byte
extern unk_c92608:byte
extern unk_c9260c:byte
extern unk_c92610:byte
extern unk_c92630:byte
extern unk_c92648:byte
extern unk_c9264c:byte
extern unk_c92650:byte
extern unk_c92654:byte
extern unk_c92658:byte
extern unk_c9265c:byte
extern unk_c92660:byte
extern unk_c92664:byte
extern unk_c92668:byte
extern unk_c9266c:byte
extern unk_c92670:byte
extern unk_c92674:byte
extern unk_c92678:byte
extern unk_c9267c:byte
extern unk_c92680:byte
extern unk_c92684:byte
extern unk_c92688:byte
extern unk_c9268c:byte
extern unk_c92690:byte
extern unk_c92694:byte
extern unk_c92698:byte
extern unk_c9269c:byte
extern unk_c926a0:byte
extern unk_c926a4:byte
extern unk_c926a8:byte
extern unk_c926ac:byte
extern unk_c926b4:byte
extern unk_c926b8:byte
extern unk_c926bc:byte
extern unk_c926c0:byte
extern unk_c926c4:byte
extern unk_c926c8:byte
extern unk_c926cc:byte
extern unk_c926d0:byte
extern unk_c926d4:byte
extern unk_c926d8:byte
extern unk_c926dc:byte
public __rwD3D9LightsOpen
public loc_755da1
public loc_755dd2
public loc_755dfd
public loc_755e28
.text segment byte public use32 'CODE'
__rwD3D9LightsOpen:
mov eax, dword ptr ds:[unk_c926c4]
push esi
xor esi, esi
cmp eax, esi
je short loc_755da1
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0138h]
add esp, 4
mov dword ptr ds:[unk_c926c4], esi
loc_755da1:
mov eax, dword ptr ds:[unk_c926c8]
mov dword ptr ds:[unk_c926b8], esi
cmp eax, esi
mov dword ptr ds:[unk_c926bc], esi
mov dword ptr ds:[unk_c926c0], esi
je short loc_755dd2
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr ds:[unk_c926c8], esi
loc_755dd2:
mov eax, dword ptr ds:[unk_c926d4]
mov dword ptr ds:[unk_c926cc], esi
cmp eax, esi
mov dword ptr ds:[unk_c926d0], esi
je short loc_755dfd
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [edx + 0138h]
add esp, 4
mov dword ptr ds:[unk_c926d4], esi
loc_755dfd:
mov dword ptr ds:[unk_c926d8], esi
mov dword ptr ds:[unk_c926dc], esi
call near ptr _RwD3D9GetCaps
mov eax, dword ptr [eax + 0A0h]
cmp eax, esi
mov dword ptr ds:[unk_c926b4], eax
pop esi
jne short loc_755e28
mov dword ptr ds:[unk_c926b4], 0FFFFFFFFh
loc_755e28:
mov dword ptr ds:[_AmbientSaturated], 0
mov dword ptr ds:[unk_8e241c], 0
mov dword ptr ds:[unk_8e2420], 0
mov dword ptr ds:[unk_8e2424], 03F800000h
mov dword ptr ds:[unk_c92648], 3
mov dword ptr ds:[unk_c9264c], 0
mov dword ptr ds:[unk_c92650], 0
mov dword ptr ds:[unk_c92654], 0
mov dword ptr ds:[unk_c92658], 03F800000h
mov dword ptr ds:[unk_c92688], 0
mov dword ptr ds:[unk_c9268c], 0
mov dword ptr ds:[unk_c92690], 0
mov dword ptr ds:[unk_c9265c], 0
mov dword ptr ds:[unk_c92660], 0
mov dword ptr ds:[unk_c92664], 0
mov dword ptr ds:[unk_c92668], 03F800000h
mov dword ptr ds:[unk_c9266c], 0
mov dword ptr ds:[unk_c92670], 0
mov dword ptr ds:[unk_c92674], 0
mov dword ptr ds:[unk_c92678], 03F800000h
mov dword ptr ds:[unk_c9267c], 0
mov dword ptr ds:[unk_c92680], 0
mov dword ptr ds:[unk_c92684], 0
mov dword ptr ds:[unk_c92694], 0
mov dword ptr ds:[unk_c92698], 0
mov dword ptr ds:[unk_c9269c], 0
mov dword ptr ds:[unk_c926a0], 0
mov dword ptr ds:[unk_c926a4], 0
mov dword ptr ds:[unk_c926a8], 0
mov dword ptr ds:[unk_c926ac], 0
mov dword ptr ds:[unk_c925e4], 0
mov dword ptr ds:[unk_c925e8], 0
mov dword ptr ds:[unk_c925ec], 0
mov dword ptr ds:[unk_c925f0], 03F800000h
mov dword ptr ds:[unk_c925f4], 0
mov dword ptr ds:[unk_c925f8], 0
mov dword ptr ds:[unk_c925fc], 0
mov dword ptr ds:[unk_c92600], 03F800000h
mov dword ptr ds:[unk_c92604], 0
mov dword ptr ds:[unk_c92608], 0
mov dword ptr ds:[unk_c9260c], 0
mov dword ptr ds:[unk_c92610], 03F800000h
mov dword ptr ds:[unk_c92630], 03F800000h
mov eax, 1
ret
db 090h,090h,090h,090h
.text ends
end
