.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z18RwRasterPopContextv:near
extern _Z18RwRasterRenderFastP8RwRasterii:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _Z19RwRasterPushContextP8RwRaster:near
extern _ZN12CPostEffects18pRasterFrontBufferE:byte
extern _ZN12CPostEffects28ImmediateModeRenderStatesSetEv:near
extern _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv:near
extern _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv:near
extern _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster:near
extern _ZN12CPostEffects9m_CCTVcolE:byte
extern __ftol2:near
extern unk_859524:byte
extern unk_8d50fe:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CPostEffects4CCTVEv
public loc_703043
public loc_70308f
.text segment byte public use32 'CODE'
_ZN12CPostEffects4CCTVEv:
sub esp, 8
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edi
push 3
push 2
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov edx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
push edx
call near ptr _Z19RwRasterPushContextP8RwRaster
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr [eax + 060h]
push 0
push 0
push ecx
call near ptr _Z18RwRasterRenderFastP8RwRasterii
call near ptr _Z18RwRasterPopContextv
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
fild dword ptr ds:[unk_c17048]
mov dword ptr [esp + 028h], 0
fmul dword ptr ds:[unk_859524]
db 0DCh,0C0h ; fadd st(0), st(0)
call near ptr __ftol2
mov dword ptr [esp + 02Ch], eax
lea esi, [eax + eax*1]
mov eax, dword ptr ds:[unk_c17048]
cdq
idiv esi
push 1
push 9
mov edi, eax
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 0Eh
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
mov edx, dword ptr ds:[_RwEngineInstance]
add esp, 040h
push ecx
push 1
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 5
push 0Ah
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 6
push 0Bh
call dword ptr [edx + 020h]
add esp, 020h
call near ptr _ZN12CPostEffects30ImmediateModeRenderStatesStoreEv
call near ptr _ZN12CPostEffects28ImmediateModeRenderStatesSetEv
test edi, edi
jle short loc_70308f
fild dword ptr [esp + 0Ch]
push ebx
fstp dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 010h]
loc_703043:
mov eax, dword ptr ds:[_ZN12CPostEffects18pRasterFrontBufferE]
fild dword ptr ds:[unk_c17044]
push eax
mov eax, dword ptr ds:[_ZN12CPostEffects9m_CCTVcolE]
xor ecx, ecx
mov cl, byte ptr ds:[unk_8d50fe]
xor edx, edx
push 0FFh
mov dl, ah
push ecx
push edx
push eax
push ebx
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 02Ch]
fstp dword ptr [esp]
push 0
call near ptr _ZN12CPostEffects8DrawQuadEffffhhhhP8RwRaster
mov ecx, dword ptr [esp + 030h]
add ecx, esi
add esp, 024h
dec edi
mov dword ptr [esp + 0Ch], ecx
jne short loc_703043
pop ebx
loc_70308f:
pop edi
pop esi
add esp, 8
jmp near ptr _ZN12CPostEffects32ImmediateModeRenderStatesReStoreEv
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
