.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _Z15RwRasterDestroyP8RwRaster:near
extern _ZN10C3dMarkers16ms_user3dMarkersE:byte
extern _ZN10C3dMarkers4InitEv:near
extern _ZN10CSpecialFX14SnapShotFramesE:byte
extern _ZN10CSpecialFX15bSnapShotActiveE:byte
extern _ZN10CSpecialFX8bLiftCamE:byte
extern _ZN10CSpecialFX9bVideoCamE:byte
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN13CBrightLights15NumBrightLightsE:byte
extern _ZN18CMotionBlurStreaks8aStreaksE:byte
extern _ZN8CMirrors7pBufferE:byte
extern _ZN8CMirrors8pZBufferE:byte
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aFinishflag:byte
extern aParticle:byte
extern gpFinishFlagTex:byte
extern sub_722880:near
extern unk_c7c618:byte
extern unk_c7c644:byte
extern unk_c7c648:byte
extern unk_c7c668:byte
extern unk_c7c66c:byte
extern unk_c7c68c:byte
extern unk_c7c690:byte
extern unk_c7c6b0:byte
extern unk_c7c6b4:byte
extern unk_c7c6b8:byte
extern unk_c7c6ba:byte
extern unk_c7c6bc:byte
extern unk_c7c6be:byte
extern unk_c7c6c0:byte
extern unk_c7c6c2:byte
extern unk_c7c6c4:byte
extern unk_c7c6c6:byte
extern unk_c7c6c8:byte
extern unk_c7c6ca:byte
extern unk_c7c6cc:byte
extern unk_c7c6ce:byte
extern unk_c7c6f8:byte
extern unk_c7c724:byte
extern unk_c7c760:byte
extern unk_c7ca20:byte
extern unk_c802e4:byte
extern unk_c802e8:byte
extern unk_c803d8:byte
public _ZN10CSpecialFX4InitEv
public loc_726900
public loc_726911
public loc_726922
public loc_7269e2
public loc_726a50
public loc_726a6d
public loc_726a85
.text segment byte public use32 'CODE'
_ZN10CSpecialFX4InitEv:
push ebx
mov eax, offset unk_c7c760
xor ebx, ebx
jmp short loc_726900
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_726900:
mov byte ptr [eax], bl
add eax, 02Ch
cmp eax, offset unk_c7ca20
jl short loc_726900
mov eax, offset _ZN10C3dMarkers16ms_user3dMarkersE
loc_726911:
mov byte ptr [eax], bl
add eax, 01Ch
cmp eax, offset unk_c802e4
jl short loc_726911
mov eax, offset unk_c802e8
loc_726922:
mov byte ptr [eax], bl
add eax, 030h
cmp eax, offset unk_c803d8
jl short loc_726922
mov eax, 2
mov ecx, 1
mov edx, 3
mov word ptr ds:[unk_c7c6bc], ax
mov word ptr ds:[unk_c7c6c2], ax
mov word ptr ds:[unk_c7c6c6], ax
mov word ptr ds:[unk_c7c6cc], ax
mov word ptr ds:[unk_c7c6b8], bx
mov word ptr ds:[unk_c7c6ba], cx
mov word ptr ds:[unk_c7c6be], cx
mov word ptr ds:[unk_c7c6c0], dx
mov word ptr ds:[unk_c7c6c4], bx
mov word ptr ds:[unk_c7c6c8], cx
mov word ptr ds:[unk_c7c6ca], cx
mov word ptr ds:[unk_c7c6ce], dx
mov dword ptr ds:[unk_c7c644], 0
mov dword ptr ds:[unk_c7c648], 0
mov dword ptr ds:[unk_c7c668], 03F800000h
mov dword ptr ds:[unk_c7c66c], 0
mov dword ptr ds:[unk_c7c68c], 0
mov dword ptr ds:[unk_c7c690], 0
mov dword ptr ds:[unk_c7c6b0], 03F800000h
mov dword ptr ds:[unk_c7c6b4], 0
mov eax, offset _ZN18CMotionBlurStreaks8aStreaksE
loc_7269e2:
mov dword ptr [eax], ebx
add eax, 054h
cmp eax, offset _ZN13CBrightLights13aBrightLightsE
jl short loc_7269e2
mov dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE], ebx
mov dword ptr ds:[unk_c7c6f8], ebx
call near ptr _ZN10C3dMarkers4InitEv
call near ptr sub_722880
mov byte ptr ds:[_ZN10CSpecialFX9bVideoCamE], bl
mov byte ptr ds:[_ZN10CSpecialFX8bLiftCamE], bl
mov dword ptr ds:[_ZN10CSpecialFX14SnapShotFramesE], ebx
mov byte ptr ds:[_ZN10CSpecialFX15bSnapShotActiveE], bl
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
mov eax, dword ptr ds:[gpFinishFlagTex]
add esp, 8
cmp eax, ebx
jne short loc_726a50
push ebx
push offset aFinishflag
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr ds:[gpFinishFlagTex], eax
loc_726a50:
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
mov eax, dword ptr ds:[_ZN8CMirrors7pBufferE]
cmp eax, ebx
je short loc_726a6d
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors7pBufferE], ebx
loc_726a6d:
mov eax, dword ptr ds:[_ZN8CMirrors8pZBufferE]
cmp eax, ebx
je short loc_726a85
push eax
call near ptr _Z15RwRasterDestroyP8RwRaster
add esp, 4
mov dword ptr ds:[_ZN8CMirrors8pZBufferE], ebx
loc_726a85:
mov dword ptr ds:[unk_c7c724], ebx
mov dword ptr ds:[unk_c7c618], ebx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
